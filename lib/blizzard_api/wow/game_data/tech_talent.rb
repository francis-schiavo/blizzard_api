# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft tech talents and tech talent trees
    #
    # @example
    #   BlizzardApi::Wow.tech_talent
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class TechTalent < Wow::GenericDataEndpoint
      setup 'tech-talent', :static, CACHE_TRIMESTER

      ##
      # Fetch tech talent trees
      #
      # @!macro request_options
      # @!macro response
      def tech_talent_trees(**) = api_request("#{base_url(:game_data)}/tech-talent-tree/index", **default_options, **)

      ##
      # Fetch a tech talent tree
      #
      # @param id [Integer] Tech talent tree id
      # @!macro request_options
      # @!macro response
      def tech_talent_tree(id, **) = api_request("#{base_url(:game_data)}/tech-talent-tree/#{id}", **default_options, **)

      ##
      # Fetch media for a tech talent
      #
      # @param id [Integer] Tech talent id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/tech-talent/#{id}", **default_options, **)
    end
  end
end
