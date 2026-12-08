# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # Simplifies the requests to Blizzard APIS
    class AccountProfile < Request
      ##
      # @param token [String] A token obtained using the authorization_code flow
      def initialize(token, **)
        super(**)
        @token = token
      end

      ##
      # Returns the account summary for WoW
      #
      # @!macro request_options
      #
      # @!macro response
      def get(**)
        api_request(base_url(:user_profile).to_s, **default_options, **)
      end

      ##
      # Returns data for protected characters
      #
      # @!macro request_options
      #
      # @!macro response
      def protected_character(realm_id, character_id, **)
        api_request("#{base_url(:user_profile)}/protected-character/#{realm_id}-#{character_id}", **default_options, **)
      end

      ##
      # Returns the collection index for the account
      #
      # @!macro request_options
      #
      # @!macro response
      def collections(**)
        api_request("#{base_url(:user_profile)}/collections", **default_options, **)
      end
      alias collection collections

      ##
      # Returns the mount collection index for the account
      #
      # @!macro request_options
      #
      # @!macro response
      def mounts(**)
        api_request("#{base_url(:user_profile)}/collections/mounts", **default_options, **)
      end

      ##
      # Returns the toy collection index for the account
      #
      # @!macro request_options
      #
      # @!macro response
      def toys(**)
        api_request("#{base_url(:user_profile)}/collections/toys", **default_options, **)
      end

      ##
      # Returns the heirloom collection index for the account
      #
      # @!macro request_options
      #
      # @!macro response
      def heirloom(**)
        api_request("#{base_url(:user_profile)}/collections/heirloom", **default_options, **)
      end

      ##
      # Returns the pet collection index for the account
      #
      # @!macro request_options
      #
      # @!macro response
      def pets(**)
        api_request("#{base_url(:user_profile)}/collections/pets", **default_options, **)
      end

      ##
      # Returns the transmogs collection index for the account
      #
      # @!macro request_options
      #
      # @!macro response
      def transmogs(**)
        api_request("#{base_url(:user_profile)}/collections/transmogs", **default_options, **)
      end

      protected

      def default_options = { ttl: CACHE_HOUR, namespace: :profile }

      def api_request(uri, **) = super(uri, **, access_token: @token)
    end
  end
end
