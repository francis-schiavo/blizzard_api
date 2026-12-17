# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III eras and era leaderboards
    #
    # @example
    #   BlizzardApi::Diablo.era
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/game-data-apis
    class Era < Diablo::GenericDataEndpoint
      protected

      def endpoint_setup
        @endpoint = 'era'
        @ttl = CACHE_TRIMESTER
      end
    end
  end
end
