# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft housing neighborhood maps and neighborhoods
    #
    # @example
    #   BlizzardApi::Wow.neighborhood_map.neighborhood(2, 17902)
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class NeighborhoodMap < Wow::GenericDataEndpoint
      setup 'neighborhood-map', :dynamic, CACHE_DAY

      ##
      # Fetch a neighborhood
      #
      # @param map_id [Integer] Neighborhood map id
      # @param id [Integer] Neighborhood id
      # @!macro request_options
      # @!macro response
      def neighborhood(map_id, id, **) = api_request("#{endpoint_uri}/#{map_id}/neighborhood/#{id}", **default_options, **)
    end
  end
end
