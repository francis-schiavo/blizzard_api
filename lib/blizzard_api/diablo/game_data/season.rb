# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III seasons and season leaderboards
    #
    # @example
    #   BlizzardApi::Diablo.season
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/game-data-apis
    class Season < Diablo::GenericDataEndpoint
      protected

      def endpoint_setup
        @endpoint = 'season'
        @ttl = CACHE_TRIMESTER
      end
    end
  end
end
