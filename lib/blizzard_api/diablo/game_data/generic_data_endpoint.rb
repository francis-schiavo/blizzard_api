# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Base class for game data endpoints (seasons and eras). Subclasses implement #endpoint_setup.
    class GenericDataEndpoint < Diablo::Request
      ##
      # @!macro init_options
      def initialize(**)
        super
        endpoint_setup
        @ttl ||= CACHE_DAY
      end

      ##
      # Fetch a list of all resources available for this endpoint
      #
      # @!macro request_options
      # @!macro response
      def index(**) = api_request("#{base_url(:game_data)}/#{@endpoint}/", **default_options, **)

      ##
      # Fetch one of the resources listed by {#index}
      #
      # @param id [Integer] One of the IDs returned by {#index}
      # @!macro request_options
      # @!macro response
      def get(id, **) = api_request("#{base_url(:game_data)}/#{@endpoint}/#{id}", **default_options, **)

      ##
      # Fetch leaderboard data for the current endpoint
      #
      # @param id [Integer] One of the IDs returned by {#index}
      # @param leaderboard_id [String] Leaderboard id, e.g. "rift-barbarian"
      # @!macro request_options
      # @!macro response
      def leaderboard(id, leaderboard_id, **options)
        opts = { **default_options, **options }
        api_request "#{base_url(:game_data)}/#{@endpoint}/#{id}/leaderboard/#{leaderboard_id}", **opts
      end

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
