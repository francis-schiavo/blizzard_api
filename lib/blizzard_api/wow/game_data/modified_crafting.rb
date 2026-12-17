# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft modified crafting categories and reagent slot types
    #
    # @example
    #   BlizzardApi::Wow.modified_crafting
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class ModifiedCrafting < Wow::GenericDataEndpoint
      setup 'modified-crafting', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#category} or {#slot_type} instead.
      #
      # @raise [ApiException] Always
      def get(_id, **_options) = raise BlizzardApi::ApiException, 'This endpoint does not have a get method'

      ##
      # Fetch modified crafting category index
      #
      # @!macro request_options
      # @!macro response
      def categories(**) = api_request("#{base_url(:game_data)}/modified-crafting/category/index", **default_options, **)

      ##
      # Fetch a modified crafting category
      #
      # @param id [Integer] Modified crafting category id
      # @!macro request_options
      # @!macro response
      def category(id, **) = api_request("#{base_url(:game_data)}/modified-crafting/category/#{id}", **default_options, **)

      ##
      # Fetch modified crafting slot type index
      #
      # @!macro request_options
      # @!macro response
      def slot_types(**) = api_request("#{base_url(:game_data)}/modified-crafting/reagent-slot-type/index", **default_options, **)

      ##
      # Fetch a modified crafting slot type
      #
      # @param id [Integer] Modified crafting slot type id
      # @!macro request_options
      # @!macro response
      def slot_type(id, **) = api_request("#{base_url(:game_data)}/modified-crafting/reagent-slot-type/#{id}", **default_options, **)
    end
  end
end
