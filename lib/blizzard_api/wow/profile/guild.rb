# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft guilds
    #
    # @example
    #   BlizzardApi::Wow.guild.roster('Azralon', 'Guild Name')
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/profile-apis
    class Guild < Wow::Request
      include BlizzardApi::Wow::Slug

      ##
      # Return data about the specified guild
      #
      # @param realm [String] Realm name or slug
      # @param guild [String] Guild name or slug
      # @!macro request_options
      # @!macro response
      def get(realm, guild, **) = guild_request(realm, guild, **)

      ##
      # Return all guild members for a specified guild
      #
      # @param realm [String] Realm name or slug
      # @param guild [String] Guild name or slug
      # @!macro request_options
      # @!macro response
      def roster(realm, guild, **) = guild_request(realm, guild, 'roster', **)

      ##
      # Return all guild achievements for a specified guild
      #
      # @param realm [String] Realm name or slug
      # @param guild [String] Guild name or slug
      # @!macro request_options
      # @!macro response
      def achievements(realm, guild, **) = guild_request(realm, guild, 'achievements', **)

      ##
      # Return guild activity
      #
      # @param realm [String] Realm name or slug
      # @param guild [String] Guild name or slug
      # @!macro request_options
      # @!macro response
      def activity(realm, guild, **) = guild_request(realm, guild, 'activity', **)

      private

      ##
      # @param variant [String, nil] Path appended to the guild URL, e.g. "roster"
      def guild_request(realm, guild, variant = nil, **)
        realm = string_to_slug(realm)
        guild = string_to_slug(guild)
        url = "#{base_url(:game_data)}/guild/#{realm}/#{guild}"
        url += "/#{variant}" if variant
        api_request(url, ttl: CACHE_DAY, namespace: :profile, **)
      end
    end
  end
end
