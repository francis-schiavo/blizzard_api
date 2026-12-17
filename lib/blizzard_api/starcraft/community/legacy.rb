# frozen_string_literal: true

module BlizzardApi
  module Starcraft
    ##
    # Starcraft II legacy community endpoints
    #
    # @example
    #   BlizzardApi::Starcraft.legacy
    #
    # @see https://community.developer.battle.net/documentation/starcraft-2/community-apis
    class Legacy < Starcraft::Request
      ##
      # Return a legacy profile
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @!macro request_options
      # @!macro response
      def profile(region_id, realm_id, profile_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/legacy/profile/#{reg}/#{realm_id}/#{profile_id}", **opts
      end

      ##
      # Return the ladders of a legacy profile
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @!macro request_options
      # @!macro response
      def ladders(region_id, realm_id, profile_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/legacy/profile/#{reg}/#{realm_id}/#{profile_id}/ladders", **opts
      end

      ##
      # Return the match history of a legacy profile
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @!macro request_options
      # @!macro response
      def match(region_id, realm_id, profile_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/legacy/profile/#{reg}/#{realm_id}/#{profile_id}/matches", **opts
      end

      ##
      # Return a legacy ladder
      #
      # @!macro sc2_regions
      # @param ladder_id [Integer] Ladder ID
      # @!macro request_options
      # @!macro response
      def ladder(region_id, ladder_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/legacy/ladder/#{reg}/#{ladder_id}", **opts
      end

      ##
      # Return legacy achievement data
      #
      # @!macro sc2_regions
      # @!macro request_options
      # @!macro response
      def achievements(region_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/legacy/data/achievements/#{reg}", **opts
      end

      ##
      # Return legacy reward data
      #
      # @!macro sc2_regions
      # @!macro request_options
      # @!macro response
      def rewards(region_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/legacy/data/rewards/#{reg}", **opts
      end
    end
  end
end
