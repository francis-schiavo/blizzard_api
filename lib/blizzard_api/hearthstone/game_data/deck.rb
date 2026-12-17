# frozen_string_literal: true

module BlizzardApi
  module Hearthstone
    ##
    # Hearthstone decks, looked up by deck code
    #
    # @example
    #   BlizzardApi::Hearthstone.deck
    #
    # @see https://community.developer.battle.net/documentation/hearthstone/game-data-apis
    # @see https://community.developer.battle.net/documentation/hearthstone/guides/decks
    class Deck < Hearthstone::GenericDataEndpoint
      ##
      # Not supported by this endpoint. Use {#get} or {#by_cards} instead.
      #
      # @raise [ApiException] Always
      def index = raise ApiException, 'This endpoint does not have a index method'

      ##
      # Find a deck by its deck code
      #
      # @param code [String] Deck code
      # @!macro request_options
      # @!macro response
      def get(code, **) = api_request("#{base_url(:community)}/deck", **default_options, code:, **)

      ##
      # Find a deck by its list of cards
      #
      # @example
      #   BlizzardApi::Hearthstone.deck.by_cards([906, 1099, 1363], 813)
      #
      # @param card_ids [Array<Integer>] Card ids. May include the hero card
      # @param hero_id [Integer, nil] Hero card id, when it is not in card_ids
      # @!macro request_options
      # @!macro response
      def by_cards(card_ids, hero_id = nil, **)
        query = { ids: card_ids.join(','), hero: hero_id }.compact
        api_request("#{base_url(:community)}/deck", **default_options, **query, **)
      end

      protected

      def endpoint_setup
        @endpoint = 'deck'
        @ttl = CACHE_TRIMESTER
      end

      def default_options = { ttl: @ttl }
    end
  end
end
