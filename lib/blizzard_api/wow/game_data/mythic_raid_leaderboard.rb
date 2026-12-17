# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft mythic raid (Hall of Fame) leaderboards
    #
    # @example
    #   BlizzardApi::Wow.mythic_raid_leaderboard
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class MythicRaidLeaderboard < Wow::Request
      ##
      # Fetch leaderboard data for given raid and faction
      #
      # @param raid [String] Raid slug, e.g. "uldir"
      # @param faction [String] Faction slug: "alliance" or "horde"
      # @!macro request_options
      # @!macro response
      def get(raid, faction, **options)
        opts = { namespace: :dynamic, ttl: CACHE_DAY, **options }
        api_request "#{base_url(:game_data)}/leaderboard/hall-of-fame/#{raid}/#{faction}", **opts
      end
    end
  end
end
