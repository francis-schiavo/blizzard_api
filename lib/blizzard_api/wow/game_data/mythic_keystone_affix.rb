# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft mythic keystone affixes
    #
    # @example
    #   BlizzardApi::Wow.mythic_keystone_affix
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class MythicKeystoneAffix < Wow::GenericDataEndpoint
      setup 'keystone-affix', :static, CACHE_TRIMESTER

      ##
      # Fetch media for a keystone affix
      #
      # @param id [Integer] Keystone affix id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/keystone-affix/#{id}", **default_options, **)
    end
  end
end
