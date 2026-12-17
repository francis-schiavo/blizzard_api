# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class CharacterTest < Minitest::Test
      REALM_NAME = 'Stormrage'
      CHARACTER_NAME = 'Schiler'

      def setup = @character = BlizzardApi::Wow.character_profile

      def test_character_get
        character_data = @character.get REALM_NAME, CHARACTER_NAME

        assert_equal 263_723_914, character_data[:id]
      end

      def test_character_achievements
        character_data = @character.achievements REALM_NAME, CHARACTER_NAME

        assert character_data.key? :total_quantity
      end

      def test_character_achievement_statistics
        character_data = @character.achievement_statistics REALM_NAME, CHARACTER_NAME

        assert character_data.key? :categories
      end

      def test_character_appearance
        character_data = @character.appearance REALM_NAME, CHARACTER_NAME

        assert character_data.key? :customizations
      end

      def test_character_collections
        character_data = @character.collections REALM_NAME, CHARACTER_NAME

        assert character_data.key? :pets
        assert character_data.key? :mounts
      end

      def test_character_mounts
        character_data = @character.mounts REALM_NAME, CHARACTER_NAME

        assert character_data.key? :mounts
      end

      def test_character_decor
        character_data = @character.decor REALM_NAME, CHARACTER_NAME

        assert character_data.key? :decor_collected
      end

      def test_character_transmogs
        character_data = @character.transmogs REALM_NAME, CHARACTER_NAME

        assert character_data.key? :appearance_sets
      end

      def test_character_pets
        character_data = @character.pets REALM_NAME, CHARACTER_NAME

        assert character_data.key? :pets
      end

      def test_character_encounters
        character_data = @character.encounters REALM_NAME, CHARACTER_NAME

        assert character_data.key? :dungeons
        assert character_data.key? :raids
      end

      def test_character_dungeons
        character_data = @character.dungeons 'Stormrage', 'Schiller'

        assert character_data.key? :expansions
      end

      def test_character_raids
        character_data = @character.raids REALM_NAME, CHARACTER_NAME

        assert character_data.key? :expansions
      end

      def test_character_equipment
        character_data = @character.equipment REALM_NAME, CHARACTER_NAME

        assert character_data.key? :equipped_items
      end

      def test_character_media
        character_data = @character.media REALM_NAME, CHARACTER_NAME

        assert_includes character_data[:assets].map { |item| item[:key] }, 'avatar'
      end

      def test_character_pvp_summary
        character_data = @character.pvp_summary REALM_NAME, CHARACTER_NAME

        assert character_data.key? :honorable_kills
      end

      def test_character_quest
        character_data = @character.quests REALM_NAME, CHARACTER_NAME, completed: true

        assert character_data.key? :quests
      end

      def test_character_specializations
        character_data = @character.specializations REALM_NAME, CHARACTER_NAME

        assert character_data.key? :specializations
      end

      def test_character_statistics
        character_data = @character.statistics REALM_NAME, CHARACTER_NAME

        assert character_data.key? :power_type
      end

      def test_character_titles
        character_data = @character.titles REALM_NAME, CHARACTER_NAME

        assert character_data[:active_title][:name][:en_US]
      end

      def test_character_mythic_keystone_profile
        character_data = @character.mythic_keystone_profile REALM_NAME, CHARACTER_NAME

        assert character_data.key? :current_period
      end

      def test_character_mythic_keystone_seasons
        character_data = @character.mythic_keystone_seasons REALM_NAME, CHARACTER_NAME, 2

        assert character_data.key? :best_runs
      end
    end
  end
end
