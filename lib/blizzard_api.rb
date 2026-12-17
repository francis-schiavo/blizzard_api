# frozen_string_literal: true

# Shared YARD documentation. This file is listed first in .yardopts so these macros exist before any other file uses them.
#
# @!macro [new] init_options
#   Accepts the region: and mode: keyword arguments of {BlizzardApi::Request#initialize}.
#
# @!macro [new] request_options
#   Accepts the request options listed in {BlizzardApi::Request::REQUEST_OPTIONS}. Any other keyword argument is
#   sent to the API as a query string parameter.
#
# @!macro [new] response
#   @return [Hash, Array, nil] The parsed response body, with symbolized keys, or nil on 304 Not Modified.
#     In :extended mode, a two element array: the HTTP response (or an {BlizzardApi::ApiResponse} when served from
#     the cache) and the parsed body, which is nil for any response other than 200
#
# @!macro [new] sc2_regions
#   @param region_id [Symbol, Integer] Starcraft II region: :US, :EU, :KO or :TW, or its numeric id. China is not supported

require_relative 'blizzard_api/configuration'
require_relative 'blizzard_api/token_manager'
require_relative 'blizzard_api/api_standards'
require_relative 'blizzard_api/api_response'
require_relative 'blizzard_api/net_http_response'
require_relative 'blizzard_api/request'
require_relative 'blizzard_api/exception'
require_relative 'blizzard_api/version'
require_relative 'blizzard_api/wow'
require_relative 'blizzard_api/diablo'
require_relative 'blizzard_api/hearthstone'
require_relative 'blizzard_api/starcraft'

##
# Ruby client for the Blizzard Battle.net APIs (World of Warcraft, Diablo III, Hearthstone and Starcraft II)
#
# @example
#   BlizzardApi.configure do |config|
#     config.app_id = ENV['BNET_APPLICATION_ID']
#     config.app_secret = ENV['BNET_APPLICATION_SECRET']
#     config.region = 'us'
#   end
#
#   BlizzardApi::Wow.realm.index
module BlizzardApi
  extend TokenManager
  extend Configuration

  ##
  # Shared Redis connection, created on first use
  #
  # @return [Redis, nil] nil when caching is disabled (see {Configuration#use_cache?})
  def self.redis_connection
    return nil unless use_cache?

    @redis_connection ||= Redis.new(url: BlizzardApi.redis_url)
  end
end
