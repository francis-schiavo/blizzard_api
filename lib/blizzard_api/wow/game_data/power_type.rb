# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft power types
    #
    # @example
    #   BlizzardApi::Wow.power_type
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PowerType < Wow::GenericDataEndpoint
      setup 'power-type', :static, CACHE_TRIMESTER
    end
  end
end
