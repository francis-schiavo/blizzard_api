# frozen_string_literal: true

##
# @!macro [new] init_options
#   @param options [Hash] Initialization options
#     @option options [String] :region API region
#     @option options [Symbol] :model API mode (:regular, :extended)

module BlizzardApi
  # Diablo III related classes
  module Diablo
    require_relative 'diablo/request'
    require_relative 'diablo/game_data/generic_data_endpoint'

    # Diablo data api
    require_relative 'diablo/game_data/season'
    require_relative 'diablo/game_data/era'

    ##
    # @!macro init_options
    # @return {Season}
    def self.season(**) = Season.new(**)

    ##
    # @!macro init_options
    # @return {Era}
    def self.era(**) = Era.new(**)

    # Diablo community api
    require_relative 'diablo/community/act'
    require_relative 'diablo/community/artisan'
    require_relative 'diablo/community/follower'
    require_relative 'diablo/community/character_class'
    require_relative 'diablo/community/item_type'
    require_relative 'diablo/community/item'
    require_relative 'diablo/community/profile'

    ##
    # @!macro init_options
    # @return {Act}
    def self.act(**) = Act.new(**)

    ##
    # @!macro init_options
    # @return {Artisan}
    def self.artisan(**) = Artisan.new(**)

    ##
    # @!macro init_options
    # @return {Follower}
    def self.follower(**) = Follower.new(**)

    ##
    # @!macro init_options
    # @return {Character}
    def self.character(**) = CharacterClass.new(**)

    ##
    # @!macro init_options
    # @return {ItemType}
    def self.item_type(**) = ItemType.new(**)

    ##
    # @!macro init_options
    # @return {Type}
    def self.item(**) = Item.new(**)

    ##
    # @!macro init_options
    # @return {Profile}
    def self.profile(**) = Profile.new(**)
  end
end
