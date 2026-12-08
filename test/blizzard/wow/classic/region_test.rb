# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class ClassicRegionTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.region

      def test_region_index
        data = @endpoint.index classic: true

        assert data.key? :regions
      end

      def test_region_index_classic1x
        data = @endpoint.index classic1x: true

        assert data.key? :regions
      end

      def test_region_get
        data = @endpoint.get 41, classic: true

        assert_equal 'US', data[:tag]
      end

      def test_region_get_classic1x
        data = @endpoint.get 81, classic1x: true

        assert_equal 'US', data[:tag]
      end
    end
  end
end
