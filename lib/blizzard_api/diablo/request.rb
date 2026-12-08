# frozen_string_literal: true

module BlizzardApi
  module Diablo
    # Diablo III requests
    class Request < BlizzardApi::Request
      ##
      # @!macro init_options
      def initialize(**)
        super
        @game = 'd3'
      end
    end
  end
end
