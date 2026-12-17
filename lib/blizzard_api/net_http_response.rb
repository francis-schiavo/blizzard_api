# frozen_string_literal: true

require 'net/http'

# Ruby's standard library HTTP namespace
module Net
  # Lets real responses be told apart from cached ones ({BlizzardApi::ApiResponse}) in extended mode
  class HTTPResponse
    # @return [Boolean] Always false, as this response came from the API
    def cached? = false
  end
end
