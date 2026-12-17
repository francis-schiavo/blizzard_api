# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft PvP data by region (used by Classic)
    #
    # @example
    #   BlizzardApi::Wow.pvp_region
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PvpRegion < Wow::GenericDataEndpoint
      setup 'pvp-region', :dynamic, CACHE_TRIMESTER

      ##
      # Returns an index of PvP seasons within the region
      #
      # @param region_id [Integer] Region ID
      # @!macro request_options
      # @!macro response
      def seasons(region_id, **) = api_request("#{endpoint_uri}/#{region_id}/pvp-season/index", **default_options, **)

      ##
      # Returns a PvP season within the region
      #
      # @param region_id [Integer] Region ID
      # @param season_id [Integer] Season ID
      # @!macro request_options
      # @!macro response
      def season(region_id, season_id, **) = api_request("#{endpoint_uri}/#{region_id}/pvp-season/#{season_id}", **default_options, **)

      ##
      # Returns an index of PvP leaderboards for a season
      #
      # @param region_id [Integer] Region ID
      # @param season_id [Integer] Season ID
      # @!macro request_options
      # @!macro response
      def leaderboards(region_id, season_id, **)
        api_request("#{endpoint_uri}/#{region_id}/pvp-season/#{season_id}/pvp-leaderboard/index", **default_options, **)
      end

      ##
      # Returns the leaderboard for a given season and bracket
      #
      # @param region_id [Integer] Region ID
      # @param season_id [Integer] Season ID
      # @param brackets [String] Bracket, e.g. "3v3"
      # @!macro request_options
      # @!macro response
      def leaderboard(region_id, season_id, brackets, **)
        api_request("#{endpoint_uri}/#{region_id}/pvp-season/#{season_id}/pvp-leaderboard/#{brackets}", **default_options, **)
      end

      ##
      # Returns a list of PvP rewards for a season
      #
      # @param region_id [Integer] Region ID
      # @param season_id [Integer] Season ID
      # @!macro request_options
      # @!macro response
      def rewards(region_id, season_id, **)
        api_request("#{endpoint_uri}/#{region_id}/pvp-season/#{season_id}/pvp-reward/index", **default_options, **)
      end
    end
  end
end
