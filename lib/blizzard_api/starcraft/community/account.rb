# frozen_string_literal: true

module BlizzardApi
  module Starcraft
    ##
    # Starcraft II player accounts
    #
    # @example
    #   BlizzardApi::Starcraft.account
    #
    # @see https://community.developer.battle.net/documentation/starcraft-2/community-apis
    class Account < Starcraft::Request
      ##
      # Return the profiles of a Battle.net account
      #
      # @param account_id [Integer] Account ID
      # @!macro request_options
      # @!macro response
      def player(account_id, **) = api_request("#{base_url(:community)}/player/#{account_id}", ttl: CACHE_DAY, **)
    end
  end
end
