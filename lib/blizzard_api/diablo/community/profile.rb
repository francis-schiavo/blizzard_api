# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III account and hero profiles. Requires an OAuth token from the authorization code flow
    #
    # @example
    #   BlizzardApi::Diablo.profile
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    # @see https://community.developer.battle.net/documentation/guides/using-oauth/authorization-code-flow
    class Profile < BlizzardApi::Diablo::Request
      ##
      # Return a user's profile data with a list of heroes
      #
      # @param battletag [String] User's BattleTag, e.g. "Name#1234"
      # @param oauth_token [String] A user token obtained using the authorization code flow
      # @!macro request_options
      # @!macro response
      def index(battletag, oauth_token, **options)
        opts = { access_token: oauth_token, ttl: CACHE_TRIMESTER, **options }
        api_request "#{base_url(:community)}/profile/#{parse_battle_tag(battletag)}/", **opts
      end

      ##
      # Return data about a hero
      #
      # @param battletag [String] User's BattleTag, e.g. "Name#1234"
      # @param oauth_token [String] A user token obtained using the authorization code flow
      # @param hero_id [Integer] Hero id
      # @!macro request_options
      # @!macro response
      def hero(battletag, oauth_token, hero_id, **options)
        opts = { access_token: oauth_token, ttl: CACHE_TRIMESTER, **options }
        api_request "#{base_url(:community)}/profile/#{parse_battle_tag(battletag)}/hero/#{hero_id}", **opts
      end

      ##
      # Return the items of a hero
      #
      # @param battletag [String] User's BattleTag, e.g. "Name#1234"
      # @param oauth_token [String] A user token obtained using the authorization code flow
      # @param hero_id [Integer] Hero id
      # @!macro request_options
      # @!macro response
      def hero_items(battletag, oauth_token, hero_id, **options)
        opts = { access_token: oauth_token, ttl: CACHE_TRIMESTER, **options }
        api_request "#{base_url(:community)}/profile/#{parse_battle_tag(battletag)}/hero/#{hero_id}/items", **opts
      end

      ##
      # Return the items of a hero's followers
      #
      # @param battletag [String] User's BattleTag, e.g. "Name#1234"
      # @param oauth_token [String] A user token obtained using the authorization code flow
      # @param hero_id [Integer] Hero id
      # @!macro request_options
      # @!macro response
      def hero_follower_items(battletag, oauth_token, hero_id, **options)
        opts = { access_token: oauth_token, ttl: CACHE_TRIMESTER, **options }
        api_request "#{base_url(:community)}/profile/#{parse_battle_tag(battletag)}/hero/#{hero_id}/follower-items", **opts
      end

      private

      def parse_battle_tag(battletag) = battletag.sub('#', '-')
    end
  end
end
