# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Hearthstone
    class MetadataTest < Minitest::Test
      def setup
        @metadata = BlizzardApi::Hearthstone.metadata
      end

      def test_metadata_index
        metadata_data = @metadata.search

        assert metadata_data[:sets]
      end

      def test_metadata_get
        metadata_data = @metadata.get 'sets'

        assert_kind_of Array, metadata_data
        assert metadata_data[0][:slug]
      end
    end
  end
end
