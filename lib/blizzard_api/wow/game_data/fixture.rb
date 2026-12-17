# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft housing fixtures
    #
    # @example
    #   BlizzardApi::Wow.fixture.search { it.where('name.en_US', 'Roof') }
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Fixture < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'fixture', :static, CACHE_TRIMESTER
    end
  end
end
