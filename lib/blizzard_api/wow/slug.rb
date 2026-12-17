# frozen_string_literal: true

require 'cgi/escape'

module BlizzardApi
  module Wow
    # Converts realm, character and guild names into URL slugs
    module Slug
      ##
      # @param string [String] A name such as "Burning Legion"
      # @return [String] The slug, e.g. "burning-legion"
      def string_to_slug(string) = CGI.escape(string.downcase.tr(' ', '-'))
    end
  end
end
