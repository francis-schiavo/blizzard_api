# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft reputation factions and tiers
    #
    # @example
    #   BlizzardApi::Wow.reputation
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Reputation < Wow::GenericDataEndpoint
      setup 'reputation', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#factions} or {#tiers} instead.
      #
      # @raise [ApiException] Always
      def index = raise BlizzardApi::ApiException, 'This endpoint does not have an index method'

      ##
      # Not supported by this endpoint. Use {#faction} or {#tier} instead.
      #
      # @raise [ApiException] Always
      def get = raise BlizzardApi::ApiException, 'This endpoint does not have a get method'

      ##
      # Return a list of reputation factions
      #
      # @!macro request_options
      # @!macro response
      def factions(**) = api_request("#{endpoint_uri('faction')}/index", **default_options, **)

      ##
      # Return data about a reputation faction
      #
      # @param id [Integer] Reputation faction id
      # @!macro request_options
      # @!macro response
      def faction(id, **) = api_request("#{endpoint_uri('faction')}/#{id}", **default_options, **)

      ##
      # Return a list of reputation tiers
      #
      # @!macro request_options
      # @!macro response
      def tiers(**) = api_request("#{endpoint_uri('tiers')}/index", **default_options, **)

      ##
      # Return data about a reputation tier
      #
      # @param id [Integer] Reputation tier id
      # @!macro request_options
      # @!macro response
      def tier(id, **) = api_request("#{endpoint_uri('tiers')}/#{id}", **default_options, **)
    end
  end
end
