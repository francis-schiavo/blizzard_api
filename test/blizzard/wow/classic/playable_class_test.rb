# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class ClassicPlayableClassTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.playable_class

      def test_playable_class_index
        data = @endpoint.index classic: true

        assert data[:classes]
      end

      def test_playable_class_get
        data = @endpoint.get 11, classic: true

        assert_equal 'Druid', data.dig(:name, :en_US)
      end
    end
  end
end
