# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft spells
    #
    # @example
    #   BlizzardApi::Wow.spell
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Spell < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'spell', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#search} instead.
      #
      # @raise [ApiException] Always
      def index = raise BlizzardApi::ApiException, 'This endpoint does not have an index method'

      ##
      # Fetch media for a spell
      #
      # @param id [Integer] Spell id
      # @!macro request_options
      # @!macro response
      def display_media(id, **) = api_request("#{base_url(:media)}/spell/#{id}", **default_options, **)
    end
  end
end
