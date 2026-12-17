# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft heirlooms
    #
    # @example
    #   BlizzardApi::Wow.heirloom
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Heirloom < Wow::GenericDataEndpoint
      setup 'heirloom', :static, CACHE_TRIMESTER
    end
  end
end
