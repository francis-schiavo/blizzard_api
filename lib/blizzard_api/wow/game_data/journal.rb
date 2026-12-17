# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft adventure journal: expansions, instances and encounters
    #
    # @example
    #   BlizzardApi::Wow.journal
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Journal < Wow::GenericDataEndpoint
      setup 'journal', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#expansions}, {#instances} or {#encounters} instead.
      #
      # @raise [ApiException] Always
      def index = raise BlizzardApi::ApiException, 'This endpoint does not have a index method'

      ##
      # Not supported by this endpoint. Use {#expansion}, {#instance} or {#encounter} instead.
      #
      # @raise [ApiException] Always
      def get(_id) = raise BlizzardApi::ApiException, 'This endpoint does not have a get method'

      ##
      # Return a list of expansion journal entries
      #
      # @!macro request_options
      # @!macro response
      def expansions(**) = api_request("#{endpoint_uri('expansion')}/index", **default_options, **)

      ##
      # Return data about an expansion journal entry
      #
      # @param id [Integer] Journal entry id
      # @!macro request_options
      # @!macro response
      def expansion(id, **) = api_request("#{endpoint_uri('expansion')}/#{id}", **default_options, **)

      ##
      # Return a list of instance journal entries
      #
      # @!macro request_options
      # @!macro response
      def instances(**) = api_request("#{endpoint_uri('instance')}/index", **default_options, **)

      ##
      # Return data about an instance journal entry
      #
      # @param id [Integer] Journal entry id
      # @!macro request_options
      # @!macro response
      def instance(id, **) = api_request("#{endpoint_uri('instance')}/#{id}", **default_options, **)

      ##
      # Fetch media for an instance journal entry
      #
      # @param id [Integer] Journal instance id
      # @!macro request_options
      # @!macro response
      def instance_media(id, **) = api_request("#{base_url(:media)}/journal-instance/#{id}", **default_options, **)

      ##
      # Return a list of encounter journal entries
      #
      # @!macro request_options
      # @!macro response
      def encounters(**) = api_request("#{endpoint_uri('encounter')}/index", **default_options, **)

      ##
      # Return data about an encounter journal entry
      #
      # @param id [Integer] Journal entry id
      # @!macro request_options
      # @!macro response
      def encounter(id, **) = api_request("#{endpoint_uri('encounter')}/#{id}", **default_options, **)

      ##
      # Search encounter journal entries
      #
      # @example
      #   BlizzardApi::Wow.journal.encounter_search { it.where('name.en_US', 'Lich King') }
      #
      # @param page [Integer] Page to return
      # @param page_size [Integer] Amount of items per page
      # @yieldparam search [SearchComposer] Add search criteria to it
      # @!macro request_options
      # @!macro response
      def encounter_search(page = 1, page_size = 100, **)
        search_options = SearchComposer.new(page, page_size)
        yield search_options if block_given?

        api_request("#{endpoint_uri('encounter', :search)}?#{search_options.to_search_query}", **default_options, **)
      end
    end
  end
end
