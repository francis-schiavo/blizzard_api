# frozen_string_literal: true

module BlizzardApi
  ##
  # Simple replacement for the http response object for cached data
  #
  # @!attribute [r] body
  #   @return [String] Raw response body
  ApiResponse = Data.define(:body)

  # Methods are added by reopening the class (rather than in a Data.define block) so type checkers see them
  class ApiResponse
    ##
    # Cached responses are always successful
    # @return [Integer]
    def code = 200

    ##
    # @return [Boolean]
    def cached? = true
  end
end
