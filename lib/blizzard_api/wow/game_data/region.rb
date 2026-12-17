# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft regions
    #
    # @example
    #   BlizzardApi::Wow.region
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Region < Wow::GenericDataEndpoint
      setup 'region', :dynamic, CACHE_TRIMESTER
    end
  end
end
