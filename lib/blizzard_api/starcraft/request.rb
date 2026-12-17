# frozen_string_literal: true

module BlizzardApi
  module Starcraft
    ##
    # Base class for Starcraft II endpoints
    class Request < BlizzardApi::Request
      # Starcraft II region IDs by region symbol (China is not supported)
      SC_REGION = { US: 1, EU: 2, KO: 3, TW: 3 }.freeze

      ##
      # @!macro init_options
      def initialize(**)
        super
        @game = 'sc2'
      end

      private

      ##
      # @param region_arg [Symbol, Integer] A {SC_REGION} key or a numeric region id
      # @return [Integer] Numeric region id
      # @raise [ArgumentError] When the region is unknown
      def resolve_region(region_arg)
        case region_arg
        in Integer then region_arg
        in Symbol if SC_REGION.key?(region_arg) then SC_REGION[region_arg]
        else raise ArgumentError, 'Invalid region, please read the documentation'
        end
      end
    end
  end
end
