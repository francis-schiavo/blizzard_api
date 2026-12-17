# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft playable classes
    #
    # @example
    #   BlizzardApi::Wow.playable_class
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PlayableClass < Wow::GenericDataEndpoint
      setup 'playable-class', :static, CACHE_TRIMESTER

      ##
      # Returns the PvP talent slots data of a specific class
      #
      # @param id [Integer] Playable class id
      # @!macro request_options
      # @!macro response
      def talent_slots(id, **) = api_request("#{endpoint_uri}/#{id}/pvp-talent-slots", **default_options, **)

      ##
      # Fetch media for a playable class
      #
      # @param id [Integer] Playable class id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/playable-class/#{id}", **default_options, **)
    end
  end
end
