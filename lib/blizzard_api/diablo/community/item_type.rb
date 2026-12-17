# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III item types
    #
    # @example
    #   BlizzardApi::Diablo.item_type
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    class ItemType < BlizzardApi::Diablo::Request
      ##
      # Return a list of item types
      #
      # @!macro request_options
      # @!macro response
      def index(**) = api_request("#{base_url(:community)}/data/item-type", ttl: CACHE_TRIMESTER, **)

      ##
      # Return more information about an item type
      #
      # @param item_type_slug [String] Item type slug
      # @!macro request_options
      # @!macro response
      def get(item_type_slug, **) = api_request("#{base_url(:community)}/data/item-type/#{item_type_slug}", ttl: CACHE_TRIMESTER, **)
    end
  end
end
