# frozen_string_literal: true

module BlizzardApi
  ##
  # Stands in for the HTTP response in :extended mode when the data was served from the cache
  #
  # @!attribute [r] body
  #   @return [String] Raw response body
  ApiResponse = Data.define(:body)

  # Methods are added by reopening the class (rather than in a Data.define block) so type checkers see them
  class ApiResponse
    # @return [Integer] Always 200, as only successful responses are cached
    def code = 200

    # @return [Boolean] Always true
    def cached? = true
  end
end
