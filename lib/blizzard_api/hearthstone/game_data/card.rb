# frozen_string_literal: true

module BlizzardApi
  module Hearthstone
    ##
    # Hearthstone cards
    #
    # @example
    #   BlizzardApi::Hearthstone.card
    #
    # @see https://community.developer.battle.net/documentation/hearthstone/game-data-apis
    # @see https://community.developer.battle.net/documentation/hearthstone/guides/card-search
    class Card < Hearthstone::GenericDataEndpoint
      # Valid options for card search
      VALID_SEARCH_OPTIONS = %i[
        set
        class
        manaCost
        attack
        health
        collectible
        rarity
        type
        minionType
        keyword
        textFilter
        gameMode
        page
        pageSize
        sort
        order
      ].freeze

      ##
      # Returns all cards matching the search criteria. Slug values come from {Metadata}
      #
      # @example
      #   BlizzardApi::Hearthstone.card.search({ class: 'mage', manaCost: 8, sort: 'name' }, validate_fields: true)
      #
      # @param search_options [Hash] Search options accepted by the endpoint. See {VALID_SEARCH_OPTIONS}
      # @option search_options [String] :set Set slug. Defaults to all sets
      # @option search_options [String] :class Class slug
      # @option search_options [Integer, String] :manaCost Mana cost, or a comma-separated list of values
      # @option search_options [Integer, String] :attack Attack, or a comma-separated list of values
      # @option search_options [Integer, String] :health Health, or a comma-separated list of values
      # @option search_options [Integer, String] :collectible 1 for collectible cards, 0 for uncollectible, '0,1' for all
      # @option search_options [String] :rarity Rarity slug
      # @option search_options [String] :type Card type slug, e.g. "minion" or "spell"
      # @option search_options [String] :minionType Minion type slug, e.g. "beast" or "murloc"
      # @option search_options [String] :keyword Keyword slug, e.g. "battlecry"
      # @option search_options [String] :textFilter A text used to filter cards. Requires the :locale option
      # @option search_options [String] :gameMode Game mode, e.g. "constructed" (default) or "battlegrounds"
      # @option search_options [Integer] :page Page number
      # @option search_options [Integer] :pageSize Results per page. Capped to the maximum allowed by the API
      # @option search_options [String] :sort The field used to sort the results: manaCost (default), attack, health or name
      # @option search_options [String] :order Sort order: "asc" (default) or "desc"
      # @param validate_fields [Boolean] Raise ArgumentError when any search option is not in {VALID_SEARCH_OPTIONS}
      # @!macro request_options
      # @!macro response
      def search(search_options = {}, validate_fields: false, **)
        validate_search_options search_options if validate_fields

        api_request("#{base_url(:community)}/cards", **default_options, **, **search_options)
      end

      ##
      # Returns a card by its id or slug
      #
      # @param id_or_slug [Integer, String] Card id or slug
      # @param game_mode [String] Game mode, e.g. "constructed" (default) or "battlegrounds"
      # @!macro request_options
      # @!macro response
      # @see https://community.developer.battle.net/documentation/hearthstone/guides/game-modes
      def get(id_or_slug, game_mode = 'constructed', **) = super(id_or_slug, gameMode: game_mode, **)

      protected

      def validate_search_options(search_options)
        search_options.each_key do |field|
          raise ArgumentError, "Unrecognized search option #{field}" unless VALID_SEARCH_OPTIONS.include? field
        end
      end

      def endpoint_setup
        @endpoint = 'cards'
        @ttl = CACHE_TRIMESTER
      end
    end
  end
end
