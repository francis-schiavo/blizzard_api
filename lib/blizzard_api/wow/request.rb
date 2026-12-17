# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # Base class for World of Warcraft endpoints
    class Request < BlizzardApi::Request
      ##
      # @!macro init_options
      def initialize(**)
        super
        @game = 'wow'
      end
    end
  end
end
