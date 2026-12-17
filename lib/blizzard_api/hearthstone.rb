# frozen_string_literal: true

module BlizzardApi
  ##
  # Hearthstone APIs. Each method returns a client for a group of endpoints
  #
  # @example
  #   BlizzardApi::Hearthstone.metadata.get('sets')
  module Hearthstone
    require_relative 'hearthstone/request'
    require_relative 'hearthstone/game_data/generic_data_endpoint'

    # Hearthstone data api
    require_relative 'hearthstone/game_data/card'
    require_relative 'hearthstone/game_data/back'
    require_relative 'hearthstone/game_data/deck'
    require_relative 'hearthstone/game_data/metadata'

    ##
    # @!macro init_options
    # @return [Card]
    def self.card(**) = Card.new(**)

    ##
    # @!macro init_options
    # @return [Back]
    def self.back(**) = Back.new(**)

    ##
    # @!macro init_options
    # @return [Deck]
    def self.deck(**) = Deck.new(**)

    ##
    # @!macro init_options
    # @return [Metadata]
    def self.metadata(**) = Metadata.new(**)
  end
end
