# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class ClassicPlayableRaceTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.playable_race

      def test_playable_race_index
        data = @endpoint.index classic: true

        assert data.key? :races
      end

      def test_playable_race_get
        data = @endpoint.get 6, classic: true

        assert_equal 'Tauren', data.dig(:name, :en_US)
      end
    end
  end
end
