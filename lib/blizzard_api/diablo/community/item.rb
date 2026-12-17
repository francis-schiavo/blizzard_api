# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III items
    #
    # @example
    #   BlizzardApi::Diablo.item
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    class Item < BlizzardApi::Diablo::Request
      ##
      # Return information about an item
      #
      # @param item_slug_and_id [String] Item slug and id, e.g. "corrupted-ashbringer-Unique_Sword_2H_104_x1"
      # @!macro request_options
      # @!macro response
      def get(item_slug_and_id, **) = api_request("#{base_url(:community)}/data/item/#{item_slug_and_id}", ttl: CACHE_TRIMESTER, **)
    end
  end
end
