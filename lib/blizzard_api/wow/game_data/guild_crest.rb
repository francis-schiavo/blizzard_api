# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft guild crest components and media
    #
    # @example
    #   BlizzardApi::Wow.guild_crest
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/game-data-apis
    class GuildCrest < Wow::GenericDataEndpoint
      setup 'guild-crest', :static, CACHE_TRIMESTER

      ##
      # Not supported by this endpoint. Use {#border_media} or {#emblem_media} instead.
      #
      # @raise [ApiException] Always
      def get = raise BlizzardApi::ApiException, 'This endpoint does not have a get method'

      ##
      # Return the media assets of a guild crest border
      #
      # @param id [Integer] Border id
      # @!macro request_options
      # @!macro response
      def border_media(id, **) = api_request("#{base_url(:media)}/#{self.class.endpoint}/border/#{id}", **default_options, **)

      ##
      # Return the media assets of a guild crest emblem
      #
      # @param id [Integer] Emblem id
      # @!macro request_options
      # @!macro response
      def emblem_media(id, **) = api_request("#{base_url(:media)}/#{self.class.endpoint}/emblem/#{id}", **default_options, **)
    end
  end
end
