# frozen_string_literal: true

module BlizzardApi
  ##
  # URL and namespace helpers shared by every {Request}
  module ApiStandards
    # URL templates for each API scope, filled in with the region and the game
    BASE_URLS = {
      game_data: 'https://%s.api.blizzard.com/data/%s',
      community: 'https://%s.api.blizzard.com/%s',
      profile: 'https://%s.api.blizzard.com/profile/%s',
      media: 'https://%s.api.blizzard.com/data/%s/media',
      user_profile: 'https://%s.api.blizzard.com/profile/user/%s',
      search: 'https://%s.api.blizzard.com/data/%s/search'
    }.freeze

    protected

    ##
    # @param scope [Symbol] One of the {BASE_URLS} keys
    # @return [String] Base URL for the scope in the current region and game
    # @raise [ArgumentError] When the scope is unknown
    def base_url(scope)
      raise ArgumentError, 'Invalid scope' unless BASE_URLS.include? scope

      format BASE_URLS[scope], region, @game
    end

    ##
    # @param options [Hash] Request options
    # @return [String] Namespace prefix for the :classic and :classic1x options, or an empty string
    def endpoint_version(options)
      case options
      in { classic: } then 'classic-'
      in { classic1x: } then 'classic1x-'
      else ''
      end
    end

    ##
    # @param options [Hash] Request options with a :namespace of :dynamic, :static or :profile
    # @return [String] Namespace such as "static-us" or "dynamic-classic-eu"
    # @raise [ArgumentError] When the namespace is invalid
    def endpoint_namespace(options)
      case options[:namespace]
      in :dynamic | :static | :profile => scope then "#{scope}-#{endpoint_version(options)}#{region}"
      else raise ArgumentError, 'Invalid namespace scope'
      end
    end
  end
end
