# frozen_string_literal: true

module BlizzardApi
  ##
  # Manages the current token and expiration date
  module TokenManager
    REDIS_TOKEN_KEY = 'access_token'

    ##
    # @!attribute access_token
    #   Current access token.
    #   @return [String] access_token
    attr_accessor :access_token

    ##
    # @!attribute expires_at
    #   Current access token expiration date.
    #   @return [String] expires_at
    attr_accessor :expires_at

    ##
    # Returns if the current token has expired
    #
    # @return [Boolean]
    def access_token_expired?
      expiration = expires_at
      access_token.nil? || expiration.nil? || expiration < Time.now
    end

    def restore_access_token # rubocop:disable Naming/PredicateMethod -- public API, renaming would break callers
      redis = redis_connection
      return false unless redis && cache_access_token

      token = redis.get(REDIS_TOKEN_KEY)
      return false if token.nil?

      self.access_token = token
      self.expires_at = Time.now + redis.ttl(REDIS_TOKEN_KEY)
      true
    end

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
