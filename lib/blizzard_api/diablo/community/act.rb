# frozen_string_literal: true

module BlizzardApi
  module Diablo
    ##
    # Diablo III acts
    #
    # @example
    #   BlizzardApi::Diablo.act
    #
    # @see https://community.developer.battle.net/documentation/diablo-3/community-apis
    class Act < BlizzardApi::Diablo::Request
      ##
      # Return a list of all acts
      #
      # @!macro request_options
      # @!macro response
      def index(**) = api_request("#{base_url(:community)}/data/act", ttl: CACHE_TRIMESTER, **)

      ##
      # Return complete information about an act
      #
      # @param id [Integer] Act id
      # @!macro request_options
      # @!macro response
      def get(id, **) = api_request("#{base_url(:community)}/data/act/#{id}", ttl: CACHE_TRIMESTER, **)
    end
  end
end
