# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class ClassicItemTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.item

      def test_item_get
        data = @endpoint.get 21_877, classic: true

        assert_equal 'Netherweave Cloth', data.dig(:name, :en_US)
      end

      def test_item_classes
        data = @endpoint.classes classic: true

        assert data[:item_classes]
      end

      def test_item_class
        data = @endpoint.item_class 1, classic: true

        assert data[:item_subclasses]
      end

      def test_subclass
        data = @endpoint.subclass 1, 1, classic: true

        assert_equal 'Soul Bag', data.dig(:display_name, :en_US)
      end

      def test_item_media
        data = @endpoint.media 25, classic: true

        assert data.key? :assets
      end
    end
  end
end
