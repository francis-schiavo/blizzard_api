# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft token price. Only {#index} is supported
    #
    # @example
    #   BlizzardApi::Wow.wow_token
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class WowToken < GenericDataEndpoint
      setup 'token', :dynamic, CACHE_HOUR

      ##
      # Not supported by this endpoint. Use {#index} instead.
      #
      # @raise [ApiException] Always
      def get = raise BlizzardApi::ApiException, 'This endpoint does not have a get method'
    end
  end
end
