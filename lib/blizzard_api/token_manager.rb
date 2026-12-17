# frozen_string_literal: true

module BlizzardApi
  ##
  # Keeps the client credentials access token shared by every request, available as module methods of {BlizzardApi}
  module TokenManager
    # Redis key used when {Configuration#cache_access_token} is enabled
    REDIS_TOKEN_KEY = 'access_token'

    # @return [String, nil] Current access token
    attr_accessor :access_token

    # @return [Time, nil] Expiration time of the current access token
    attr_accessor :expires_at

    ##
    # @return [Boolean] Whether there is no token or it has expired
    def access_token_expired?
      expiration = expires_at
      access_token.nil? || expiration.nil? || expiration < Time.now
    end

    ##
    # Loads the access token from Redis when {Configuration#cache_access_token} is enabled
    #
    # @return [Boolean] Whether a cached token was found
    def restore_access_token # rubocop:disable Naming/PredicateMethod -- public API, renaming would break callers
      redis = redis_connection
      return false unless redis && cache_access_token

      token = redis.get(REDIS_TOKEN_KEY)
      return false if token.nil?

      self.access_token = token
      self.expires_at = Time.now + redis.ttl(REDIS_TOKEN_KEY)
      true
    end

    ##
    # Stores a token returned by the OAuth endpoint, and caches it in Redis when {Configuration#cache_access_token} is
    # enabled
    #
    # @param token_data [Hash] Parsed OAuth response with access_token and expires_in
    # @raise [ApiException] When the response does not contain a token
    def save_access_token(token_data)
      case token_data.transform_keys(&:to_sym)
      in { access_token: String => token, expires_in: Integer => ttl }
        self.expires_at = Time.now + ttl
        self.access_token = token
      else raise ApiException, "Unable to obtain an access token: #{token_data}"
      end

      redis_connection&.setex(REDIS_TOKEN_KEY, ttl, token) if cache_access_token
    end
  end
end
