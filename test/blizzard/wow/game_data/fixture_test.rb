# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class FixtureTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.fixture

      def test_fixture_index
        data = @endpoint.index

        assert data.key? :fixtures
      end

      def test_fixture_get
        data = @endpoint.get 141

        assert_equal 'Stucco', data.dig(:name, :en_US)
      end

      def test_fixture_search
        data = @endpoint.search(1, 100) do |search_options|
          search_options.where 'name.en_US', 'Roof'
        end

        assert_predicate data[:results], :any?
      end
    end
  end
end
