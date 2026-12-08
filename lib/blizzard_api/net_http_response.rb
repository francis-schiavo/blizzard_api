# frozen_string_literal: true

require 'net/http'

module Net
  # Lets real responses be told apart from cached ones ({BlizzardApi::ApiResponse}) in extended mode
  class HTTPResponse
    def cached? = false
  end
end
