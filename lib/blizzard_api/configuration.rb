# frozen_string_literal: true

module BlizzardApi
  ##
  # Global settings, available as module methods of {BlizzardApi}
  module Configuration
    # @return [String] Application client ID
    # @see https://develop.battle.net/access/clients
    attr_accessor :app_id

    # @return [String] Application client secret
    # @see https://develop.battle.net/access/clients
    attr_accessor :app_secret

    # @return [String] Default region, e.g. "us" or "eu"
    attr_accessor :region

    # @return [Symbol] Default response mode. :regular (default) returns only the parsed body and raises
    #   {ApiException} on errors; :extended returns the HTTP response alongside the parsed body
    attr_accessor :mode

    # @return [String, nil] Redis connection URL. Responses are cached only when this is set
    attr_accessor :redis_url

    # @return [Boolean] Whether to also store the access token in Redis so other processes can reuse it
    attr_accessor :cache_access_token

    ##
    # Sets the configuration values
    #
    # @yieldparam config [Configuration] The {BlizzardApi} module itself
    #
    # @example
    #   BlizzardApi.configure do |config|
    #     config.app_id = ENV['BNET_APPLICATION_ID']
    #     config.app_secret = ENV['BNET_APPLICATION_SECRET']
    #     config.region = 'us'
    #     config.redis_url = 'redis://localhost:6379/0'
    #     config.cache_access_token = true
    #   end
    def configure = yield self

    ##
    # Sets the default mode on the extending module
    def self.extended(base) = base.mode = :regular

    ##
    # Whether responses should be cached in Redis
    #
    # @return [Boolean]
    def use_cache? = !redis_url.nil?
  end
end
