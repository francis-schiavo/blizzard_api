# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class DecorTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.decor

      def test_decor_index
        data = @endpoint.index

        assert data.key? :decor_items
      end

      def test_decor_get
        data = @endpoint.get 80

        assert_equal 'Ornate Stonework Fireplace', data.dig(:name, :en_US)
      end

      def test_decor_search
        data = @endpoint.search(1, 100) do |search_options|
          search_options.where 'name.en_US', 'Fireplace'
          search_options.order_by 'id'
        end

        assert_equal 80, data.dig(:results, 0, :data, :id)
      end
    end
  end
end
