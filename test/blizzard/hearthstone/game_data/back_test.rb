# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Hearthstone
    class BackTest < Minitest::Test
      def setup = @back = BlizzardApi::Hearthstone.back

      def test_back_index
        back_data = @back.search

        assert back_data[:cardBacks]
      end

      def test_back_get
        back_data = @back.get 2

        assert back_data[:slug]
      end

      def test_back_search_validate_fields
        back_data = @back.search({ sort: 'name', order: 'asc' }, validate_fields: true)

        assert back_data[:cardBacks]
      end

      def test_back_search_validate_fields_rejects_unknown_field
        assert_raises(ArgumentError) { @back.search({ card_back_category: 1 }, validate_fields: true) }
      end
    end
  end
end
