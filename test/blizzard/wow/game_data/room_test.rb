# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class RoomTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.room

      def test_room_index
        data = @endpoint.index

        assert data.key? :rooms
      end

      def test_room_get
        data = @endpoint.get 1

        assert_equal 'Square Room (Small)', data.dig(:name, :en_US)
      end

      def test_room_search
        data = @endpoint.search(1, 100) do |search_options|
          search_options.where 'name.en_US', 'Square'
        end

        assert_predicate data[:results], :any?
      end
    end
  end
end
