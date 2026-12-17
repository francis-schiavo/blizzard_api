# frozen_string_literal: true

module BlizzardApi
  module Starcraft
    ##
    # Starcraft II profiles
    #
    # @example
    #   BlizzardApi::Starcraft.profile
    #
    # @see https://community.developer.battle.net/documentation/starcraft-2/community-apis
    class Profile < Starcraft::Request
      ##
      # Return static profile data (achievements, categories, criteria and rewards) of a region
      #
      # @!macro sc2_regions
      # @!macro request_options
      # @!macro response
      def static(region_id, **)
        reg = resolve_region(region_id)
        api_request("#{base_url(:community)}/static/profile/#{reg}", ttl: CACHE_DAY, **)
      end

      ##
      # Return a profile metadata
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @!macro request_options
      # @!macro response
      def metadata(region_id, realm_id, profile_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/metadata/profile/#{reg}/#{realm_id}/#{profile_id}", **opts
      end

      ##
      # Return a profile
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @!macro request_options
      # @!macro response
      def profile(region_id, realm_id, profile_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/profile/#{reg}/#{realm_id}/#{profile_id}", **opts
      end

      ##
      # Return a profile ladder summary
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @!macro request_options
      # @!macro response
      def ladder_summary(region_id, realm_id, profile_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/profile/#{reg}/#{realm_id}/#{profile_id}/ladder/summary", **opts
      end

      ##
      # Return a profile ladder
      #
      # @!macro sc2_regions
      # @param realm_id [Integer] Realm ID
      # @param profile_id [Integer] Profile ID
      # @param ladder_id [Integer] Ladder ID
      # @!macro request_options
      # @!macro response
      def ladder(region_id, realm_id, profile_id, ladder_id, **options)
        reg = resolve_region(region_id)
        opts = { ttl: CACHE_DAY, **options }
        api_request "#{base_url(:community)}/profile/#{reg}/#{realm_id}/#{profile_id}/ladder/#{ladder_id}", **opts
      end
    end
  end
end
