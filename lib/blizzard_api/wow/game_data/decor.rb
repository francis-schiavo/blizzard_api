# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft housing decor
    #
    # @example
    #   BlizzardApi::Wow.decor.search { it.where('name.en_US', 'Fireplace') }
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Decor < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'decor', :static, CACHE_TRIMESTER
    end
  end
end
