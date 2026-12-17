# frozen_string_literal: true

require 'net/http'
require 'uri'
require 'json'
require 'redis'

module BlizzardApi
  ##
  # Base class for every endpoint. Handles authentication, caching and response formatting.
  class Request
    include ApiStandards

    # One hour, in seconds
    CACHE_HOUR = 3600
    # One day, in seconds
    CACHE_DAY = 24 * CACHE_HOUR
    # Three (commercial) months, in seconds
    CACHE_TRIMESTER = CACHE_DAY * 90

    ##
    # Keyword arguments that configure the request itself. Anything else is sent to the API as a query string
    # parameter, e.g. locale: 'en_US'.
    #
    # - :namespace [Symbol] Overrides the default namespace: :static, :dynamic or :profile
    # - :classic [Boolean] World of Warcraft only: use the Classic (progression) namespace
    # - :classic1x [Boolean] World of Warcraft only: use the Classic Era namespace
    # - :access_token [String] Overrides the access token
    # - :ignore_cache [Boolean] Skips the cache
    # - :ttl [Integer] Overrides the time, in seconds, the response is cached
    # - :since [Time] Sends an If-Modified-Since header. Always skips the cache
    # - :headers [Hash] Extra HTTP headers, by header name
    # - :format Not used, only removed from the query string
    #
    # @example
    #   BlizzardApi::Wow.realm.get('azralon', locale: 'pt_BR', ignore_cache: true)
    REQUEST_OPTIONS = %i[ignore_cache ttl format access_token namespace classic classic1x headers since].freeze

    # @return [String] API region
    attr_accessor :region

    # @return [Symbol] API mode (:regular or :extended)
    attr_accessor :mode

    ##
    # Requests a new access token if there isn't a valid one yet
    #
    # @param region [String, nil] API region. Defaults to {Configuration#region}
    # @param mode [Symbol, nil] API mode, :regular or :extended. Defaults to {Configuration#mode}
    def initialize(region: nil, mode: nil, **)
      @region = region || BlizzardApi.region
      @mode = mode || BlizzardApi.mode
      # Use the shared access_token, or create one if it doesn't exists. This avoids unnecessary calls to create tokens.
      create_access_token if BlizzardApi.access_token_expired?
    end

    protected

    ##
    # Restores the access token from the cache or requests a new one using the client credentials flow
    #
    # @return [void]
    def create_access_token
      return if BlizzardApi.restore_access_token

      request = Net::HTTP::Post.new('/oauth/token')
      request.basic_auth(BlizzardApi.app_id, BlizzardApi.app_secret)
      request.set_form_data(grant_type: 'client_credentials')

      response = Net::HTTP.start("#{BlizzardApi.region}.battle.net", 443, use_ssl: true) { it.request(request) }
      BlizzardApi.save_access_token(JSON.parse(response.body))
    end

    ##
    # Performs a GET request, serving it from the cache when possible
    #
    # @param url [String] Full URL, including the query string
    # @param options [Hash] Request options, see {REQUEST_OPTIONS}
    # @!macro response
    def request(url, **options)
      parsed_url = URI.parse(url)
      data = find_in_cache(parsed_url.to_s) if using_cache?(options)

      # If data was found that means cache is enabled and valid
      return prepare_response(data) if data

      response = consume_api(parsed_url, **options)

      handle_cache_on_response(parsed_url, response, **options)
    end

    ##
    # Caches successful responses and formats the result
    #
    # @!macro response
    def handle_cache_on_response(parsed_url, response, **options)
      response_data = case response.code.to_i
                      when 200 then response.body
                      when 304 then nil
                      else return prepare_response(nil, response)
                      end

      save_in_cache(parsed_url.to_s, response.body, options[:ttl] || CACHE_DAY) if using_cache?(options)
      prepare_response(response_data, response)
    end

    ##
    # Splits request options ({REQUEST_OPTIONS}) from query string parameters and performs the request
    #
    # @param uri [String] Endpoint URL, which may already contain a query string
    # @param query_string [Hash] Request options and query string parameters
    # @!macro response
    def api_request(uri, **query_string)
      # Separates request options from api fields and options. Any user-defined option will be treated as api field.
      options = query_string.slice(*REQUEST_OPTIONS)
      query_string = query_string.except(*REQUEST_OPTIONS)

      query_string[:namespace] = endpoint_namespace(options) if options.key?(:namespace)

      # In case uri already have query string parameters joins them with &
      unless query_string.empty?
        separator = uri.include?('?') ? '&' : '?'
        uri = "#{uri}#{separator}#{URI.encode_www_form(query_string)}"
      end

      request(uri, **options)
    end

    private

    ##
    # Formats the response according to {#mode}
    #
    # @param data [String, nil] Raw response body
    # @param response [Net::HTTPResponse, nil] HTTP response, nil when served from the cache
    # @!macro response
    def prepare_response(data, response = nil)
      parsed_data = JSON.parse(data, symbolize_names: true) unless data.nil?

      return parsed_data unless mode == :extended

      [response || ApiResponse.new(data), parsed_data]
    end

    ##
    # @param options [Hash] Request options
    # @return [Boolean] Whether the request may be read from and written to the cache
    def using_cache?(options)
      return false if options.key?(:since)

      !options.fetch(:ignore_cache, false)
    end

    def http_connection(url)
      host = url.host #: String
      Net::HTTP.new(host, url.port).tap do |http|
        http.use_ssl = true
        http.keep_alive_timeout = 30
      end
    end

    ##
    # @return [Net::HTTPResponse]
    # @raise [ApiException] In :regular mode, when the API responds with anything other than 200 or 304
    def consume_api(url, **options)
      # Creates a HTTP connection and request to ensure thread safety
      request = Net::HTTP::Get.new(url)

      add_headers(request, options)

      http_connection(url).request(request).tap do |response|
        code = response.code.to_i
        if mode == :regular && ![200, 304].include?(code)
          raise ApiException.new("Request failed with code '#{response.code}' details: #{response.to_hash}", code)
        end
      end
    end

    def add_headers(request, options)
      # Blizzard API documentation states the preferred way to send the access_token is using Bearer token on header
      request['Authorization'] = "Bearer #{options.fetch(:access_token, BlizzardApi.access_token)}"
      # Format If-modified-since option
      request['If-Modified-Since'] = options[:since].httpdate if options.key?(:since)
      options[:headers]&.each { |header, content| request[header] = content }
    end

    def save_in_cache(resource_url, data, ttl) = BlizzardApi.redis_connection&.setex(resource_url, ttl, data)

    def find_in_cache(resource_url) = BlizzardApi.redis_connection&.get(resource_url)
  end
end
