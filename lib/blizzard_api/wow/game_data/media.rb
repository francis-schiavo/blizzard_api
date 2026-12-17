# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft media search. Only {#search} is supported
    #
    # @example
    #   BlizzardApi::Wow.media
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Media < Wow::GenericDataEndpoint
      include BlizzardApi::Wow::Searchable

      setup 'media', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#search} instead.
      #
      # @raise [ApiException] Always
      def index(_options = nil) = raise BlizzardApi::ApiException, 'This endpoint does not have a index method'

      ##
      # Not supported by this endpoint. Use {#search} instead.
      #
      # @raise [ApiException] Always
      def get(_options = nil) = raise BlizzardApi::ApiException, 'This endpoint does not have a get method'
    end
  end
end
