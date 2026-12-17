# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft titles
    #
    # @example
    #   BlizzardApi::Wow.title
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Title < Wow::GenericDataEndpoint
      setup 'title', :static, CACHE_TRIMESTER
    end
  end
end
