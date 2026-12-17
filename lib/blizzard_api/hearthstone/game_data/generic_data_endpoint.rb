# frozen_string_literal: true

module BlizzardApi
  module Hearthstone
    ##
    # Base class for Hearthstone endpoints. Subclasses implement #endpoint_setup.
    #
    # Blizzard labels these "Game Data APIs", but they are served from the community base URL.
    class GenericDataEndpoint < Hearthstone::Request
      ##
      # @!macro init_options
      def initialize(**)
        super
        endpoint_setup
        @ttl ||= CACHE_DAY
      end

      ##
      # Fetch all resources of this endpoint
      #
      # @!macro request_options
      # @!macro response
      def search(**) = api_request("#{base_url(:community)}/#{@endpoint}/", **default_options, **)

      ##
      # Fetch a single resource
      #
      # @param id [Integer, String] Resource id or slug
      # @!macro request_options
      # @!macro response
      def get(id, **) = api_request("#{base_url(:community)}/#{@endpoint}/#{id}", **default_options, **)

      protected

      ##
      # Sets @endpoint and @ttl
      #
      # @abstract
      def endpoint_setup = raise NotImplementedError

      def default_options = { ttl: @ttl }
    end
  end
end
