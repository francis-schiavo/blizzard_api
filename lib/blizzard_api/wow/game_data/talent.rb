# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft talents, talent trees and PvP talents
    #
    # @example
    #   BlizzardApi::Wow.talent
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Talent < Wow::GenericDataEndpoint
      setup 'talent', :static, CACHE_TRIMESTER

      ##
      # Fetch talent trees
      #
      # @!macro request_options
      # @!macro response
      def talent_trees(**) = api_request("#{base_url(:game_data)}/talent-tree/index", **default_options, **)

      ##
      # Fetch a talent tree
      #
      # @param talent_tree_id [Integer] Talent tree id
      # @param spec_id [Integer] Playable specialization id
      # @!macro request_options
      # @!macro response
      def talent_tree(talent_tree_id, spec_id, **)
        api_request("#{base_url(:game_data)}/talent-tree/#{talent_tree_id}/playable-specialization/#{spec_id}",
                    **default_options, **)
      end

      ##
      # Fetch the nodes of a talent tree
      #
      # @param talent_tree_id [Integer] Talent tree id
      # @!macro request_options
      # @!macro response
      def talent_tree_nodes(talent_tree_id, **)
        api_request("#{base_url(:game_data)}/talent-tree/#{talent_tree_id}", **default_options, **)
      end

      ##
      # Fetch PvP talents
      #
      # @!macro request_options
      # @!macro response
      def pvp_talents(**) = api_request("#{base_url(:game_data)}/pvp-talent/index", **default_options, **)

      ##
      # Fetch a PvP talent
      #
      # @param id [Integer] PvP talent id
      # @!macro request_options
      # @!macro response
      def pvp_talent(id, **) = api_request("#{base_url(:game_data)}/pvp-talent/#{id}", **default_options, **)
    end
  end
end
