# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft playable races
    #
    # @example
    #   BlizzardApi::Wow.playable_race
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PlayableRace < Wow::GenericDataEndpoint
      setup 'playable-race', :static, CACHE_TRIMESTER
    end
  end
end
