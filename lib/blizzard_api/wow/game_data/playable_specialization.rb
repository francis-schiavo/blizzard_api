# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # This class allows access to World of Warcraft playable specializations
    #
    # @see https://develop.battle.net/documentation/api-reference/world-of-warcraft-game-data-api
    #
    # You can get an instance of this class using the default region as follows:
    #   spec = BlizzardApi::Wow.playable_specialization
    class PlayableSpecialization < Wow::GenericDataEndpoint
      setup 'playable-specialization', :static, CACHE_TRIMESTER

      ##
      # Fetch media for one of the playable specializations listed by the {#index} using its *id*
      #
      # @param id [Integer] Playable specialization id
      #
      # @!macro request_options
      #
      # @!macro response
      def media(id, **)
        api_request("#{base_url(:media)}/playable-specialization/#{id}", **default_options, **)
      end
    end
  end
end
