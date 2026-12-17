# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # Base class for game data endpoints that follow the usual index/get pattern. Subclasses call {.setup}.
    class GenericDataEndpoint < Wow::Request
      class << self
        # @return [String] Endpoint path, e.g. "playable-class"
        attr_accessor :endpoint
        # @return [Symbol] Default namespace (:static, :dynamic or :profile)
        attr_accessor :namespace
        # @return [Integer] Default cache time, in seconds
        attr_accessor :ttl

        ##
        # Configures the endpoint
        #
        # @param endpoint [String] Endpoint path, e.g. "playable-class"
        # @param namespace [Symbol] Default namespace (:static, :dynamic or :profile)
        # @param ttl [Integer] Default cache time, in seconds
        # @return [void]
        def setup(endpoint, namespace, ttl)
          self.endpoint = endpoint
          self.namespace = namespace
          self.ttl = ttl
        end
      end

      ##
      # Fetch a list of all resources available for this endpoint
      #
      # @!macro request_options
      # @!macro response
      def index(**) = api_request("#{endpoint_uri}/index", **default_options, **)

      ##
      # Fetch one of the resources listed by {#index}
      #
      # @param id [Integer] One of the IDs returned by the {#index}
      # @!macro request_options
      # @!macro response
      def get(id, **) = api_request("#{endpoint_uri}/#{id}", **default_options, **)

      protected

      ##
      # @param variant [String, nil] Suffix appended to the endpoint path, e.g. "category" for "achievement-category"
      # @param scope [Symbol] One of the {ApiStandards::BASE_URLS} keys
      # @return [String]
      def endpoint_uri(variant = nil, scope = :game_data)
        endpoint = variant ? "#{self.class.endpoint}-#{variant}" : self.class.endpoint
        "#{base_url(scope)}/#{endpoint}"
      end

      def default_options = { namespace: self.class.namespace, ttl: self.class.ttl }
    end
  end
end
