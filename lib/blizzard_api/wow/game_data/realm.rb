# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft realms
    #
    # @example
    #   BlizzardApi::Wow.realm
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Realm < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'realm', :dynamic, CACHE_TRIMESTER
    end
  end
end
