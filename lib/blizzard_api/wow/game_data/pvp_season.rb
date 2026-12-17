# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft PvP seasons, leaderboards and rewards
    #
    # @example
    #   BlizzardApi::Wow.pvp_season
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PvpSeason < Wow::GenericDataEndpoint
      setup 'pvp-season', :dynamic, CACHE_TRIMESTER

      ##
      # Returns an index of PvP leaderboards for a season
      #
      # @param season_id [Integer] Season ID
      # @!macro request_options
      # @!macro response
      def leaderboards(season_id, **) = api_request("#{endpoint_uri}/#{season_id}/pvp-leaderboard/index", **default_options, **)

      ##
      # Returns the leaderboard for a given season and bracket
      #
      # @param season_id [Integer] Season ID
      # @param brackets [String] Bracket, e.g. "3v3"
      # @!macro request_options
      # @!macro response
      def leaderboard(season_id, brackets, **)
        api_request("#{endpoint_uri}/#{season_id}/pvp-leaderboard/#{brackets}", **default_options, **)
      end

      ##
      # Returns a list of PvP rewards for a season
      #
      # @param season_id [Integer] Season ID
      # @!macro request_options
      # @!macro response
      def rewards(season_id, **) = api_request("#{endpoint_uri}/#{season_id}/pvp-reward/index", **default_options, **)
    end
  end
end
