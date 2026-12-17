# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft connected realms
    #
    # @example
    #   BlizzardApi::Wow.connected_realm
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class ConnectedRealm < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'connected-realm', :dynamic, CACHE_TRIMESTER
    end
  end
end
