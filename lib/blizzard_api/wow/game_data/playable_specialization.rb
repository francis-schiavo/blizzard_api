# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft playable specializations
    #
    # @example
    #   BlizzardApi::Wow.playable_specialization
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class PlayableSpecialization < Wow::GenericDataEndpoint
      setup 'playable-specialization', :static, CACHE_TRIMESTER

      ##
      # Fetch media for a playable specialization
      #
      # @param id [Integer] Playable specialization id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/playable-specialization/#{id}", **default_options, **)
    end
  end
end
