# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III artisans and recipes
    #
    # @example
    #   BlizzardApi::Diablo.artisan
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    class Artisan < BlizzardApi::Diablo::Request
      ##
      # Return data about an artisan by its slug
      #
      # @param artisan_slug [String] Artisan slug, e.g. "blacksmith"
      # @!macro request_options
      # @!macro response
      def get(artisan_slug, **) = api_request("#{base_url(:community)}/data/artisan/#{artisan_slug}", ttl: CACHE_TRIMESTER, **)

      ##
      # Return data about an artisan recipe
      #
      # @param artisan_slug [String] Artisan slug
      # @param recipe_slug [String] Recipe slug
      # @!macro request_options
      # @!macro response
      def recipe(artisan_slug, recipe_slug, **options)
        opts = { ttl: CACHE_TRIMESTER, **options }
        api_request "#{base_url(:community)}/data/artisan/#{artisan_slug}/recipe/#{recipe_slug}", **opts
      end
    end
  end
end
