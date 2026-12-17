# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III character classes and skills
    #
    # @example
    #   BlizzardApi::Diablo.character
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    class CharacterClass < BlizzardApi::Diablo::Request
      ##
      # Return information about a class
      #
      # @param class_slug [String] Class slug, e.g. "barbarian"
      # @!macro request_options
      # @!macro response
      def get(class_slug, **) = api_request("#{base_url(:community)}/data/hero/#{class_slug}", ttl: CACHE_TRIMESTER, **)

      ##
      # Return information about a class skill
      #
      # @param class_slug [String] Class slug
      # @param skill_slug [String] Skill slug
      # @!macro request_options
      # @!macro response
      def skill(class_slug, skill_slug, **options)
        opts = { ttl: CACHE_TRIMESTER, **options }
        api_request "#{base_url(:community)}/data/hero/#{class_slug}/skill/#{skill_slug}", **opts
      end
    end
  end
end
