# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Wow
    class RealmTest < Minitest::Test
      def setup = @endpoint = BlizzardApi::Wow.realm

      def test_realm_index
        data = @endpoint.index

        assert data.key? :realms
      end

      def test_realm_get
        data = @endpoint.get 'azralon'

        assert_equal 'azralon', data[:slug]
      end

      def test_realm_search
        data = @endpoint.search do |options|
          options.where 'name.en_US', %w[Azralon Nemesis]
        end

        assert_equal 2, data[:results].size
      end
    end
  end
end
