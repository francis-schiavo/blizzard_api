# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft creatures, creature families and creature types
    #
    # @example
    #   BlizzardApi::Wow.creature
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Creature < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'creature', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#search} instead.
      #
      # @raise [ApiException] Always
      def index = raise BlizzardApi::ApiException, 'Creatures endpoint does not have an index method'

      ##
      # Fetch all creature families
      #
      # @!macro request_options
      # @!macro response
      def families(**) = api_request("#{endpoint_uri('family')}/index", **default_options, **)

      ##
      # Fetch a creature family
      #
      # @param id [Integer] Creature family id
      # @!macro request_options
      # @!macro response
      def family(id, **) = api_request("#{endpoint_uri('family')}/#{id}", **default_options, **)

      ##
      # Fetch media for a creature family
      #
      # @param id [Integer] Creature family id
      # @!macro request_options
      # @!macro response
      def family_media(id, **) = api_request("#{base_url(:media)}/creature-family/#{id}", **default_options, **)

      ##
      # Fetch all creature types
      #
      # @!macro request_options
      # @!macro response
      def types(**) = api_request("#{endpoint_uri('type')}/index", **default_options, **)

      ##
      # Fetch a creature type
      #
      # @param id [Integer] Creature type id
      # @!macro request_options
      # @!macro response
      def type(id, **) = api_request("#{endpoint_uri('type')}/#{id}", **default_options, **)

      ##
      # Fetch media for a creature display
      #
      # @param id [Integer] Creature display id
      # @!macro request_options
      # @!macro response
      def display_media(id, **) = api_request("#{base_url(:media)}/creature-display/#{id}", **default_options, **)
    end
  end
end
