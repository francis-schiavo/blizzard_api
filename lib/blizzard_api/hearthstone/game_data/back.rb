# frozen_string_literal: true

module BlizzardApi
  module Hearthstone
    ##
    # Hearthstone card backs
    #
    # @example
    #   BlizzardApi::Hearthstone.back
    #
    # @see https://community.developer.battle.net/documentation/hearthstone/game-data-apis
    # @see https://community.developer.battle.net/documentation/hearthstone/guides/card-backs
    class Back < Hearthstone::GenericDataEndpoint
      # Valid options for card back search
      VALID_SEARCH_OPTIONS = %i[
        cardBackCategory
        textFilter
        sort
        order
      ].freeze

      ##
      # Returns all card backs matching the search criteria
      #
      # @param search_options [Hash] Search options accepted by the endpoint. See {VALID_SEARCH_OPTIONS}
      # @option search_options [String] :cardBackCategory A valid card back category
      # @option search_options [String] :textFilter A text used to filter card backs. Requires the :locale option
      # @option search_options [String] :sort The field used to sort the results, e.g. "name". Defaults to date (desc)
      # @option search_options [String] :order Sort order: "asc" (default) or "desc"
      # @param validate_fields [Boolean] Raise ArgumentError when any search option is not in {VALID_SEARCH_OPTIONS}
      # @!macro request_options
      # @!macro response
      def search(search_options = {}, validate_fields: false, **)
        validate_search_options search_options if validate_fields

        api_request("#{base_url(:community)}/cardbacks", **default_options, **, **search_options)
      end

      protected

      def validate_search_options(search_options)
        search_options.each_key do |field|
          raise ArgumentError, "Unrecognized search option #{field}" unless VALID_SEARCH_OPTIONS.include? field
        end
      end

      def endpoint_setup
        @endpoint = 'cardbacks'
        @ttl = CACHE_TRIMESTER
      end
    end
  end
end
