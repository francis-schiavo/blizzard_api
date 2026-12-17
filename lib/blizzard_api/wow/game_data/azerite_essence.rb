# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft azerite essences
    #
    # @example
    #   BlizzardApi::Wow.azerite_essence
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class AzeriteEssence < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'azerite-essence', :static, CACHE_TRIMESTER

      ##
      # Fetch media for an azerite essence
      #
      # @param id [Integer] Azerite essence id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/azerite-essence/#{id}", **default_options, **)
    end
  end
end
