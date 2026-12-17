# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft mythic keystone leaderboards
    #
    # @example
    #   BlizzardApi::Wow.mythic_keystone_leaderboard
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class MythicKeystoneLeaderboard < Wow::Request
      ##
      # Fetch mythic keystone leaderboards for the specified realm
      #
      # @param connected_realm_id [Integer] Connected realm id, see {ConnectedRealm}
      # @!macro request_options
      # @!macro response
      def index(connected_realm_id, **options) = api_request "#{endpoint_uri(connected_realm_id)}/index", **default_options(options)

      ##
      # Fetch mythic keystone leaderboard for the specified realm, dungeon and period
      #
      # @param connected_realm_id [Integer] Connected realm id, see {ConnectedRealm}
      # @param dungeon_id [Integer] Dungeon id, see {MythicKeystone#dungeons}
      # @param period [Integer] Period id, see {MythicKeystone#periods}
      # @!macro request_options
      # @!macro response
      def get(connected_realm_id, dungeon_id, period, **options)
        api_request "#{endpoint_uri(connected_realm_id)}/#{dungeon_id}/period/#{period}", **default_options(options)
      end

      private

      def default_options(options) = { ttl: CACHE_DAY, namespace: :dynamic, **options }

      def endpoint_uri(connected_realm_id) = "#{base_url(:game_data)}/connected-realm/#{connected_realm_id}/mythic-leaderboard"
    end
  end
end
