# frozen_string_literal: true

module BlizzardApi
  module Starcraft
    ##
    # Starcraft II grandmaster ladder and ladder seasons
    #
    # @example
    #   BlizzardApi::Starcraft.ladder
    #
    # @see https://community.developer.battle.net/documentation/starcraft-2/community-apis
    class Ladder < Starcraft::Request
      ##
      # Return the grandmaster leaderboard of a region
      #
      # @!macro sc2_regions
      # @!macro request_options
      # @!macro response
      def grandmaster(region_id, **)
        reg = resolve_region(region_id)
        api_request("#{base_url(:community)}/ladder/grandmaster/#{reg}", ttl: CACHE_DAY, **)
      end

      ##
      # Return the current ladder season of a region
      #
      # @!macro sc2_regions
      # @!macro request_options
      # @!macro response
      def season(region_id, **)
        reg = resolve_region(region_id)
        api_request("#{base_url(:community)}/ladder/season/#{reg}", ttl: CACHE_DAY, **)
      end
    end
  end
end
