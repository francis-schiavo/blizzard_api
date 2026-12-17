# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft battle pets and pet abilities
    #
    # @example
    #   BlizzardApi::Wow.pet
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Pet < Wow::GenericDataEndpoint
      setup 'pet', :static, CACHE_TRIMESTER

      ##
      # Fetch media for a pet
      #
      # @param id [Integer] Pet id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/pet/#{id}", **default_options, **)

      ##
      # Fetch all pet abilities
      #
      # @!macro request_options
      # @!macro response
      def abilities(**) = api_request("#{endpoint_uri('ability')}/index", **default_options, **)

      ##
      # Fetch a pet ability
      #
      # @param id [Integer] Pet ability id
      # @!macro request_options
      # @!macro response
      def ability(id, **) = api_request("#{endpoint_uri('ability')}/#{id}", **default_options, **)

      ##
      # Fetch media for a pet ability
      #
      # @param id [Integer] Pet ability id
      # @!macro request_options
      # @!macro response
      def ability_media(id, **) = api_request("#{base_url(:media)}/pet-ability/#{id}", **default_options, **)
    end
  end
end
