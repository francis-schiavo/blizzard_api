# frozen_string_literal: true

module BlizzardApi
  module Hearthstone
    ##
    # Base class for Hearthstone endpoints
    class Request < BlizzardApi::Request
      ##
      # @!macro init_options
      def initialize(**)
        super
        @game = 'hearthstone'
      end
    end
  end
end
