# frozen_string_literal: true

module BlizzardApi
  module Hearthstone
    ##
    # Hearthstone metadata (sets, classes, rarities, keywords, etc.)
    #
    # @example
    #   BlizzardApi::Hearthstone.metadata
    #
    # @see https://community.developer.battle.net/documentation/hearthstone/game-data-apis
    # @see https://community.developer.battle.net/documentation/hearthstone/guides/metadata
    class Metadata < Hearthstone::GenericDataEndpoint
      protected

      def endpoint_setup
        @endpoint = 'metadata'
        @ttl = CACHE_TRIMESTER
      end
    end
  end
end
