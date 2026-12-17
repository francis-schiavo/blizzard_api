# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft auction houses and commodities
    #
    # @example
    #   BlizzardApi::Wow.auction
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Auction < Wow::Request
      ##
      # Return all auction houses for the specified connected realm. Classic only
      #
      # @param connected_realm_id [Integer] A valid connected realm id
      # @!macro request_options
      # @!macro response
      def index(connected_realm_id, **options)
        opts = { ttl: CACHE_HOUR, namespace: :dynamic, **options }
        api_request "#{base_url(:game_data)}/connected-realm/#{connected_realm_id}/auctions/index", **opts
      end

      ##
      # Return all active auctions for the specified connected realm
      #
      # @param connected_realm_id [Integer] A valid connected realm id
      # @param auction_house_id [Integer, nil] Auction house id from {#index}. Classic only
      # @!macro request_options
      # @!macro response
      def get(connected_realm_id, auction_house_id = nil, **)
        url = "#{base_url(:game_data)}/connected-realm/#{connected_realm_id}/auctions"
        url += "/#{auction_house_id}" unless auction_house_id.nil?

        api_request(url, ttl: CACHE_HOUR, namespace: :dynamic, **)
      end

      ##
      # Return all active commodity auctions for the region
      #
      # @!macro request_options
      # @!macro response
      def commodities(**options)
        opts = { ttl: CACHE_HOUR, namespace: :dynamic, **options }

        api_request "#{base_url(:game_data)}/auctions/commodities", **opts
      end
    end
  end
end
