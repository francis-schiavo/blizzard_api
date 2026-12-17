# frozen_string_literal: true

module BlizzardApi
  ##
  # World of Warcraft APIs. Each method returns a client for a group of endpoints
  #
  # @example
  #   BlizzardApi::Wow.achievement.get(6)
  module Wow
    require_relative 'wow/request'
    require_relative 'wow/game_data/generic_data_endpoint'
    require_relative 'wow/search/search_composer'
    require_relative 'wow/search/search_request'
    require_relative 'wow/slug'

    # WoW data api
    require_relative 'wow/game_data/achievement'
    require_relative 'wow/game_data/auction'
    require_relative 'wow/game_data/azerite_essence'
    require_relative 'wow/game_data/connected_realm'
    require_relative 'wow/game_data/covenant'
    require_relative 'wow/game_data/creature'
    require_relative 'wow/game_data/decor'
    require_relative 'wow/game_data/fixture'
    require_relative 'wow/game_data/fixture_hook'
    require_relative 'wow/game_data/guild_crest'
    require_relative 'wow/game_data/heirloom'
    require_relative 'wow/game_data/item'
    require_relative 'wow/game_data/item_appearance'
    require_relative 'wow/game_data/journal'
    require_relative 'wow/game_data/media'
    require_relative 'wow/game_data/modified_crafting'
    require_relative 'wow/game_data/mount'
    require_relative 'wow/game_data/mythic_keystone_affix'
    require_relative 'wow/game_data/mythic_keystone'
    require_relative 'wow/game_data/mythic_raid_leaderboard'
    require_relative 'wow/game_data/mythic_keystone_leaderboard'
    require_relative 'wow/game_data/neighborhood_map'
    require_relative 'wow/game_data/pet'
    require_relative 'wow/game_data/playable_class'
    require_relative 'wow/game_data/playable_race'
    require_relative 'wow/game_data/playable_specialization'
    require_relative 'wow/game_data/power_type'
    require_relative 'wow/game_data/profession'
    require_relative 'wow/game_data/pvp_region'
    require_relative 'wow/game_data/pvp_season'
    require_relative 'wow/game_data/pvp_tier'
    require_relative 'wow/game_data/quest'
    require_relative 'wow/game_data/realm'
    require_relative 'wow/game_data/region'
    require_relative 'wow/game_data/reputation'
    require_relative 'wow/game_data/room'
    require_relative 'wow/game_data/spell'
    require_relative 'wow/game_data/talent'
    require_relative 'wow/game_data/tech_talent'
    require_relative 'wow/game_data/title'
    require_relative 'wow/game_data/toy'
    require_relative 'wow/game_data/wow_token'

    ##
    # @!macro init_options
    # @return [Achievement]
    def self.achievement(**) = Achievement.new(**)

    ##
    # @!macro init_options
    # @return [Auction]
    def self.auction(**) = Auction.new(**)

    ##
    # @!macro init_options
    # @return [AzeriteEssence]
    def self.azerite_essence(**) = AzeriteEssence.new(**)

    ##
    # @!macro init_options
    # @return [ConnectedRealm]
    def self.connected_realm(**) = ConnectedRealm.new(**)

    ##
    # @!macro init_options
    # @return [Covenant]
    def self.covenant(**) = Covenant.new(**)

    ##
    # @!macro init_options
    # @return [Creature]
    def self.creature(**) = Creature.new(**)

    ##
    # @!macro init_options
    # @return [Decor]
    def self.decor(**) = Decor.new(**)

    ##
    # @!macro init_options
    # @return [Fixture]
    def self.fixture(**) = Fixture.new(**)

    ##
    # @!macro init_options
    # @return [FixtureHook]
    def self.fixture_hook(**) = FixtureHook.new(**)

    ##
    # @!macro init_options
    # @return [GuildCrest]
    def self.guild_crest(**) = GuildCrest.new(**)

    ##
    # @!macro init_options
    # @return [Heirloom]
    def self.heirloom(**) = Heirloom.new(**)

    ##
    # @!macro init_options
    # @return [Item]
    def self.item(**) = Item.new(**)

    ##
    # @!macro init_options
    # @return [Item]
    def self.item_appearance(**) = ItemAppearance.new(**)

    ##
    # @!macro init_options
    # @return [Journal]
    def self.journal(**) = Journal.new(**)

    ##
    # @!macro init_options
    # @return [Media]
    def self.media(**) = Media.new(**)

    ##
    # @!macro init_options
    # @return [ModifiedCrafting]
    def self.modified_crafting(**) = ModifiedCrafting.new(**)

    ##
    # @!macro init_options
    # @return [Mount]
    def self.mount(**) = Mount.new(**)

    ##
    # @!macro init_options
    # @return [MythicKeystoneAffix]
    def self.mythic_keystone_affix(**) = MythicKeystoneAffix.new(**)

    ##
    # @!macro init_options
    # @return [MythicKeystone]
    def self.mythic_keystone(**) = MythicKeystone.new(**)

    ##
    # @!macro init_options
    # @return [MythicRaidLeaderboard]
    def self.mythic_raid_leaderboard(**) = MythicRaidLeaderboard.new(**)

    ##
    # @!macro init_options
    # @return [MythicKeystoneLeaderboard]
    def self.mythic_keystone_leaderboard(**) = MythicKeystoneLeaderboard.new(**)

    ##
    # @!macro init_options
    # @return [NeighborhoodMap]
    def self.neighborhood_map(**) = NeighborhoodMap.new(**)

    ##
    # @!macro init_options
    # @return [Pet]
    def self.pet(**) = Pet.new(**)

    ##
    # @!macro init_options
    # @return [PlayableClass]
    def self.playable_class(**) = PlayableClass.new(**)

    ##
    # @!macro init_options
    # @return [Race]
    def self.playable_race(**) = PlayableRace.new(**)

    ##
    # @!macro init_options
    # @return [PlayableSpecialization]
    def self.playable_specialization(**) = PlayableSpecialization.new(**)

    ##
    # @!macro init_options
    # @return [PowerType]
    def self.power_type(**) = PowerType.new(**)

    ##
    # @!macro init_options
    # @return [Profession]
    def self.profession(**) = Profession.new(**)

    ##
    # @!macro init_options
    # @return [PvpRegion]
    def self.pvp_region(**) = PvpRegion.new(**)

    ##
    # @!macro init_options
    # @return [PvpSeason]
    def self.pvp_season(**) = PvpSeason.new(**)

    ##
    # @!macro init_options
    # @return [PvpTier]
    def self.pvp_tier(**) = PvpTier.new(**)

    ##
    # @!macro init_options
    # @return [Quest]
    def self.quest(**) = Quest.new(**)

    ##
    # @!macro init_options
    # @return [Realm]
    def self.realm(**) = Realm.new(**)

    ##
    # @!macro init_options
    # @return [Region]
    def self.region(**) = Region.new(**)

    ##
    # @!macro init_options
    # @return [Reputation]
    def self.reputation(**) = Reputation.new(**)

    ##
    # @!macro init_options
    # @return [Room]
    def self.room(**) = Room.new(**)

    ##
    # @!macro init_options
    # @return [Spell]
    def self.spell(**) = Spell.new(**)

    ##
    # @!macro init_options
    # @return [Talent]
    def self.talent(**) = Talent.new(**)

    ##
    # @!macro init_options
    # @return [TechTalent]
    def self.tech_talent(**) = TechTalent.new(**)

    ##
    # @!macro init_options
    # @return [Title]
    def self.title(**) = Title.new(**)

    ##
    # @!macro init_options
    # @return [Toy]
    def self.toy(**) = Toy.new(**)

    ##
    # @!macro init_options
    # @return [WowToken]
    def self.wow_token(**) = WowToken.new(**)

    require_relative 'wow/profile/account_profile'
    require_relative 'wow/profile/guild'
    require_relative 'wow/profile/character_profile'

    ##
    # @param token [String] A user token obtained using the authorization code flow
    # @!macro init_options
    # @return [AccountProfile]
    # @see https://community.developer.battle.net/documentation/guides/using-oauth/authorization-code-flow
    def self.profile(token, **) = AccountProfile.new(token, **)

    ##
    # @!macro init_options
    # @return [Guild]
    def self.guild(**) = Guild.new(**)

    ##
    # @!macro init_options
    # @return [CharacterProfile]
    def self.character_profile(**) = CharacterProfile.new(**)
  end
end
