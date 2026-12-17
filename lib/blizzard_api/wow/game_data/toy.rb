# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft toys
    #
    # @example
    #   BlizzardApi::Wow.toy
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Toy < Wow::GenericDataEndpoint
      setup 'toy', :static, CACHE_TRIMESTER
    end
  end
end
