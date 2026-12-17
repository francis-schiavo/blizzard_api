# frozen_string_literal: true

module BlizzardApi
  module Starcraft
    ##
    # Starcraft II leagues
    #
    # @example
    #   BlizzardApi::Starcraft.league
    #
    # @see https://community.developer.battle.net/documentation/starcraft-2/game-data-apis
    class League < Starcraft::Request
      ##
      # Return a league
      #
      # @param season_id [Integer] Season id
      # @param queue_id [Integer] Queue id, e.g. 201 for 1v1 LotV
      # @param team_type [Integer] Team type: 0 for arranged, 1 for random
      # @param league_id [Integer] League id, from 0 (Bronze) to 6 (Grandmaster)
      # @!macro request_options
      # @!macro response
      def get(season_id, queue_id, team_type, league_id, **options)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:game_data)}/league/#{season_id}/#{queue_id}/#{team_type}/#{league_id}", **opts
      end
    end
  end
end
