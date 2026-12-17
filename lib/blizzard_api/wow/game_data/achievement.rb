# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft achievements, achievement categories and achievement media
    #
    # @example
    #   BlizzardApi::Wow.achievement
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class Achievement < Wow::GenericDataEndpoint
      setup 'achievement', :static, CACHE_TRIMESTER

      ##
      # Return a list of achievement categories
      #
      # @!macro request_options
      # @!macro response
      def categories(**) = api_request("#{endpoint_uri('category')}/index", **default_options, **)

      ##
      # Return an achievement category
      #
      # @param id [Integer] Achievement category id
      # @!macro request_options
      # @!macro response
      def category(id, **) = api_request("#{endpoint_uri('category')}/#{id}", **default_options, **)

      ##
      # Fetch media assets for an achievement
      #
      # @param id [Integer] Achievement id
      # @!macro request_options
      # @!macro response
      def media(id, **) = api_request("#{base_url(:media)}/achievement/#{id}", **default_options, **)
    end
  end
end
