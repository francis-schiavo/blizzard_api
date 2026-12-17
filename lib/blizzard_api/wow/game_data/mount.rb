# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft mounts
    #
    # @example
    #   BlizzardApi::Wow.mount
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Mount < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'mount', :static, CACHE_TRIMESTER
    end
  end
end
