# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft mythic keystone dungeons, periods and seasons
    #
    # @example
    #   BlizzardApi::Wow.mythic_keystone
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class MythicKeystone < Wow::GenericDataEndpoint
      setup 'mythic-keystone', :dynamic, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#dungeon}, {#period} or {#season} instead.
      #
      # @raise [ApiException] Always
      def get = raise BlizzardApi::ApiException, 'Mythic keystone endpoint does not have a get method'

      ##
      # Fetch all mythic keystone dungeons
      #
      # @!macro request_options
      # @!macro response
      def dungeons(**) = api_request("#{endpoint_uri}/dungeon/index", **default_options, **)

      ##
      # Fetch a mythic keystone dungeon
      #
      # @param id [Integer] Dungeon id
      # @!macro request_options
      # @!macro response
      def dungeon(id, **) = api_request("#{endpoint_uri}/dungeon/#{id}", **default_options, **)

      ##
      # Fetch all mythic keystone periods
      #
      # @!macro request_options
      # @!macro response
      def periods(**) = api_request("#{endpoint_uri}/period/index", **default_options, **)

      ##
      # Fetch a mythic keystone period
      #
      # @param id [Integer] Mythic keystone period id
      # @!macro request_options
      # @!macro response
      def period(id, **) = api_request("#{endpoint_uri}/period/#{id}", **default_options, **)

      ##
      # Fetch all mythic keystone seasons
      #
      # @!macro request_options
      # @!macro response
      def seasons(**) = api_request("#{endpoint_uri}/season/index", **default_options, **)

      ##
      # Fetch a mythic keystone season
      #
      # @param id [Integer] Mythic keystone season id
      # @!macro request_options
      # @!macro response
      def season(id, **) = api_request("#{endpoint_uri}/season/#{id}", **default_options, **)
    end
  end
end
