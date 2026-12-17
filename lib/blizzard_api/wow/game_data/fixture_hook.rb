# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft housing fixture hooks
    #
    # @example
    #   BlizzardApi::Wow.fixture_hook.get(2503)
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class FixtureHook < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'fixture-hook', :static, CACHE_TRIMESTER
    end
  end
end
