# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class NeighborhoodMapTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.neighborhood_map

      def test_neighborhood_map_index
        data = @endpoint.index

        assert data.key? :maps
      end

      def test_neighborhood_map_get
        data = @endpoint.get 2

        assert_equal 2, data[:id]
      end

      def test_neighborhood_get
        data = @endpoint.neighborhood 2, 17_902

        assert_equal 2, data.dig(:neighborhood_map, :id)
      end
    end
  end
end
