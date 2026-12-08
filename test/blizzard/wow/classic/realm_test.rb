# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class ClassicRealmTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.realm

      def test_realm_index
        data = @endpoint.index classic1x: true

        assert data.key? :realms
      end

      def test_realm_get
        data = @endpoint.get 'atiesh', classic1x: true

        assert_equal 'atiesh', data[:slug]
      end

      def test_realm_search
        data = @endpoint.search(1, 100, classic1x: true) do |search_options|
          search_options.where 'name.en_US', %w[Mankrik Pagle]
        end

        assert_equal 2, data[:results].size
      end
    end
  end
end
