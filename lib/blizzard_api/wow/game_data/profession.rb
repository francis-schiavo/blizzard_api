# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft professions, skill tiers and recipes
    #
    # @example
    #   BlizzardApi::Wow.profession
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Profession < Wow::GenericDataEndpoint
      setup 'profession', :static, CACHE_TRIMESTER

      ##
      # Fetch media for a profession
      #
      # @param id [Integer] Profession id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/profession/#{id}", **default_options, **)

      ##
      # Fetch a skill tier of a profession
      #
      # @param id [Integer] Profession id
      # @param tier_id [Integer] Profession skill tier id
      # @!macro request_options
      # @!macro response
      def skill_tier(id, tier_id, **) = api_request("#{base_url(:game_data)}/profession/#{id}/skill-tier/#{tier_id}", **default_options, **)

      ##
      # Fetch data for a recipe
      #
      # @param id [Integer] Recipe id
      # @!macro request_options
      # @!macro response
      def recipe(id, **) = api_request("#{base_url(:game_data)}/recipe/#{id}", **default_options, **)

      ##
      # Fetch media for a recipe
      #
      # @param id [Integer] Recipe id
      # @!macro request_options
      # @!macro response
      def recipe_media(id, **) = api_request("#{base_url(:media)}/recipe/#{id}", **default_options, **)
    end
  end
end
