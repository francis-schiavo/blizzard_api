# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft account profile of the user who authorized the token
    #
    # @example
    #   BlizzardApi::Wow.profile(user_token).mounts
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/profile-apis
    # @see https://community.developer.battle.net/documentation/guides/using-oauth/authorization-code-flow
    class AccountProfile < Request
      ##
      # @param token [String] A user token obtained using the authorization code flow
      # @!macro init_options
      def initialize(token, **)
        super(**)
        @token = token
      end

      ##
      # Returns the account summary for WoW
      #
      # @!macro request_options
      # @!macro response
      def get(**) = api_request(base_url(:user_profile).to_s, **default_options, **)

      ##
      # Returns data for a protected character
      #
      # @param realm_id [Integer] Realm id
      # @param character_id [Integer] Character id
      # @!macro request_options
      # @!macro response
      def protected_character(realm_id, character_id, **)
        api_request("#{base_url(:user_profile)}/protected-character/#{realm_id}-#{character_id}", **default_options, **)
      end

      ##
      # Returns the collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def collections(**) = api_request("#{base_url(:user_profile)}/collections", **default_options, **)
      alias collection collections

      ##
      # Returns the mount collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def mounts(**) = api_request("#{base_url(:user_profile)}/collections/mounts", **default_options, **)

      ##
      # Returns the toy collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def toys(**) = api_request("#{base_url(:user_profile)}/collections/toys", **default_options, **)

      ##
      # Returns the heirloom collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def heirlooms(**) = api_request("#{base_url(:user_profile)}/collections/heirlooms", **default_options, **)
      alias heirloom heirlooms

      ##
      # Returns the housing decor collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def decor(**) = api_request("#{base_url(:user_profile)}/collections/decor", **default_options, **)

      ##
      # Returns the pet collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def pets(**) = api_request("#{base_url(:user_profile)}/collections/pets", **default_options, **)

      ##
      # Returns the transmogs collection index for the account
      #
      # @!macro request_options
      # @!macro response
      def transmogs(**) = api_request("#{base_url(:user_profile)}/collections/transmogs", **default_options, **)

      protected

      def default_options = { ttl: CACHE_HOUR, namespace: :profile }

      ##
      # Sends the user token instead of the application token
      def api_request(uri, **) = super(uri, **, access_token: @token)
    end
  end
end
