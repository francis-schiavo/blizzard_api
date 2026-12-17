# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class FixtureHookTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.fixture_hook

      def test_fixture_hook_index
        data = @endpoint.index

        assert data.key? :fixture_hooks
      end

      def test_fixture_hook_get
        data = @endpoint.get 2503

        assert_equal 141, data.dig(:parent_fixture, :id)
      end

      def test_fixture_hook_search
        data = @endpoint.search(1, 10) { it.order_by 'id' }

        assert_predicate data[:results], :any?
      end
    end
  end
end
