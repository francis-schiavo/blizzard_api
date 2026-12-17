# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft housing rooms
    #
    # @example
    #   BlizzardApi::Wow.room.search { it.where('name.en_US', 'Square') }
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Room < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'room', :static, CACHE_TRIMESTER
    end
  end
end
