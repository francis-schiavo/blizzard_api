# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III followers
    #
    # @example
    #   BlizzardApi::Diablo.follower
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    class Follower < BlizzardApi::Diablo::Request
      ##
      # Return information about a follower
      #
      # @param follower_slug [String] Follower slug
      # @!macro request_options
      # @!macro response
      def get(follower_slug, **) = api_request("#{base_url(:community)}/data/follower/#{follower_slug}", ttl: CACHE_TRIMESTER, **)
    end
  end
end
