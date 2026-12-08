# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  class ExtendedModeTest < Minitest::Test
    def setup = @power_types = BlizzardApi::Wow.power_type(mode: :extended)

    def test_extended_mode
      response, power_types = @power_types.index ignore_cache: true

      assert_equal 200, response.code.to_i
      assert power_types.key? :power_types
    end

    def test_extended_mode_error
      response, power_type = @power_types.get 999_999, ignore_cache: true

      assert_equal 404, response.code.to_i
      assert_nil power_type
    end
  end
end
