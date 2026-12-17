# frozen_string_literal: true

module BlizzardApi
  ##
  # Raised when a request fails. In :regular mode this includes any response other than 200 or 304
  class ApiException < RuntimeError
    # @return [Integer, nil] HTTP status code, when the error came from an API response
    attr_reader :code

    ##
    # @param msg [String] Error message
    # @param code [Integer, nil] HTTP status code
    def initialize(msg = '', code = nil)
      @code = code
      super(msg)
    end
  end
end
