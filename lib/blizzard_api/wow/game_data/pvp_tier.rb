# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft PvP tiers
    #
    # @example
    #   BlizzardApi::Wow.pvp_tier
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PvpTier < Wow::GenericDataEndpoint
      setup 'pvp-tier',  :static, CACHE_TRIMESTER

      ##
      # Returns media assets for a PvP tier
      #
      # @param id [Integer] PvP tier id
      # @!macro request_options
      # @!macro response
      def tier_media(id, **) = api_request("#{base_url(:media)}/#{self.class.endpoint}/#{id}", **default_options, **)
    end
  end
end
