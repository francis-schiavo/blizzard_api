# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # World of Warcraft character profiles
    #
    # @example
    #   BlizzardApi::Wow.character_profile.get('Azralon', 'Charactername')
    #
    # @see https://community.developer.battle.net/documentation/world-of-warcraft/profile-apis
    class CharacterProfile < Wow::Request
      include BlizzardApi::Wow::Slug

      ##
      # Return character basic data
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def get(realm, character, **) = character_request(realm, character, **)

      ##
      # Return character achievements
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def achievements(realm, character, **) = character_request(realm, character, 'achievements', **)

      ##
      # Return character achievements statistics
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def achievement_statistics(realm, character, **) = character_request(realm, character, 'achievements/statistics', **)

      ##
      # Return character appearance
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def appearance(realm, character, **) = character_request(realm, character, 'appearance', **)

      ##
      # Return a character's collections
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def collections(realm, character, **) = character_request(realm, character, 'collections', **)

      ##
      # Return a character's pet collection
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def pets(realm, character, **) = character_request(realm, character, 'collections/pets', **)

      ##
      # Return a character's mount collection
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def mounts(realm, character, **) = character_request(realm, character, 'collections/mounts', **)

      ##
      # Return a character's toy collection
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def toys(realm, character, **) = character_request(realm, character, 'collections/toys', **)

      ##
      # Return a character's heirloom collection
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def heirlooms(realm, character, **) = character_request(realm, character, 'collections/heirlooms', **)

      ##
      # Return a character's housing decor collection
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def decor(realm, character, **) = character_request(realm, character, 'collections/decor', **)

      ##
      # Return a character's transmog collection
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def transmogs(realm, character, **) = character_request(realm, character, 'collections/transmogs', **)

      ##
      # Return a character's encounter summary
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def encounters(realm, character, **) = character_request(realm, character, 'encounters', **)

      ##
      # Return a character's dungeon progress
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def dungeons(realm, character, **) = character_request(realm, character, 'encounters/dungeons', **)

      ##
      # Return a character's raid progress
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def raids(realm, character, **) = character_request(realm, character, 'encounters/raids', **)

      ##
      # Return a summary of a house built by a character
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @param house_number [Integer] House number, starting at 1
      # @!macro request_options
      # @!macro response
      def house(realm, character, house_number, **) = character_request(realm, character, "house/house-#{house_number}", **)

      ##
      # Return character equipment
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def equipment(realm, character, **) = character_request(realm, character, 'equipment', **)

      ##
      # Return a character's hunter pets
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def hunter_pets(realm, character, **) = character_request(realm, character, 'hunter-pets', **)

      ##
      # Return character media
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def media(realm, character, **) = character_request(realm, character, 'character-media', **)

      ##
      # Return the mythic keystone profile of a character
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def mythic_keystone_profile(realm, character, **) = character_request(realm, character, 'mythic-keystone-profile', **)

      ##
      # Return the mythic keystone season details of a character
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @param season [Integer] Season ID if you want only a specific season or nil to include all.
      # @!macro request_options
      # @!macro response
      def mythic_keystone_seasons(realm, character, season = nil, **)
        character_request(realm, character, "mythic-keystone-profile/season/#{season}", **)
      end

      ##
      # Return professions from a character
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def professions(realm, character, **) = character_request(realm, character, 'professions', **)

      ##
      # Return character status. Use it to detect characters that were deleted or transferred
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      # @see https://us.forums.blizzard.com/en/blizzard/t/data-protection-notice-and-faq/609
      def status(realm, character, **) = character_request(realm, character, 'status', **)

      ##
      # Return the pvp bracket of a character
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @param bracket [String] Pvp bracket
      # @!macro request_options
      # @!macro response
      def pvp_bracket(realm, character, bracket, **) = character_request(realm, character, "pvp-bracket/#{bracket}", **)

      ##
      # Return the pvp summary of a character
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def pvp_summary(realm, character, **) = character_request(realm, character, 'pvp-summary', **)

      ##
      # Return a character's quests
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @param completed [Boolean] Return only completed quests
      # @!macro request_options
      #
      # @!macro response
      def quests(realm, character, completed: false, **)
        character_request(realm, character, completed ? 'quests/completed' : 'quests', **)
      end

      ##
      # Return a character's reputations
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def reputation(realm, character, **) = character_request(realm, character, 'reputations', **)

      ##
      # Return a character's soulbinds
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def soulbinds(realm, character, **) = character_request(realm, character, 'soulbinds', **)

      ##
      # Return a character's specialization
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def specializations(realm, character, **) = character_request(realm, character, 'specializations', **)

      ##
      # Return a character's statistics
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def statistics(realm, character, **) = character_request(realm, character, 'statistics', **)

      ##
      # Return a character's titles
      #
      # @param realm [String] Realm name or slug
      # @param character [String] Character name
      # @!macro request_options
      # @!macro response
      def titles(realm, character, **) = character_request(realm, character, 'titles', **)

      private

      def default_options = { ttl: CACHE_HOUR, namespace: :profile }

      ##
      # @param variant [String, nil] Path appended to the character URL, e.g. "equipment"
      def character_request(realm, character, variant = nil, **)
        uri = "#{base_url(:profile)}/character/#{string_to_slug(realm)}/#{string_to_slug(character)}"
        uri += "/#{variant}" if variant
        api_request(uri, **default_options, **)
      end
    end
  end
end
