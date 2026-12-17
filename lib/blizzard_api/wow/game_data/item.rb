# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft items, item classes and item sets
    #
    # @example
    #   BlizzardApi::Wow.item
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Item < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'item', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#search} instead.
      #
      # @raise [ApiException] Always
      def index = raise BlizzardApi::ApiException, 'This endpoint does not have an index method'

      ##
      # Return a list of item classes
      #
      # @!macro request_options
      # @!macro response
      def classes(**) = api_request("#{endpoint_uri('class')}/index", **default_options, **)
      alias item_classes classes

      ##
      # Return data about an item class
      #
      # @param id [Integer] Item class id
      # @!macro request_options
      # @!macro response
      def item_class(id, **) = api_request("#{endpoint_uri('class')}/#{id}", **default_options, **)

      ##
      # Return all subclasses of a given class
      #
      # @param id [Integer] Item class id
      # @param subclass_id [Integer] Item subclass id
      # @!macro request_options
      # @!macro response
      def subclass(id, subclass_id, **) = api_request("#{endpoint_uri('class')}/#{id}/item-subclass/#{subclass_id}", **default_options, **)
      alias item_subclass subclass

      ##
      # Fetch media for an item
      #
      # @param id [Integer] Item id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/item/#{id}", **default_options, **)

      ##
      # Return a list of item sets
      #
      # @!macro request_options
      # @!macro response
      def sets(**) = api_request("#{endpoint_uri('set')}/index", **default_options, **)

      ##
      # Return data about an item set
      #
      # @param id [Integer] Item set id
      # @!macro request_options
      # @!macro response
      def set(id, **) = api_request("#{endpoint_uri('set')}/#{id}", **default_options, **)
    end
  end
end
