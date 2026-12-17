# frozen_string_literal: true

require 'test_helper'

module BlizzardApi
  module Hearthstone
    class DeckTest < Minitest::Test
      def setup = @deck = BlizzardApi::Hearthstone.deck

      def test_deck_get
        deck_data = @deck.get 'AAECAQcG+wyd8AKS+AKggAOblAPanQMMS6IE/web8wLR9QKD+wKe+wKz/AL1gAOXlAOalAOSnwMA'

        assert deck_data[:hero]
      end

      def test_deck_by_cards
        card_ids = [906, 1099, 1363, 1367, 46_706, 48_099, 48_759, 49_184, 50_071, 50_278, 51_714, 52_109, 52_632, 52_715,
                    53_409, 53_413, 53_756, 53_969, 54_148, 54_425, 54_431, 54_874, 54_898, 54_917, 55_166, 55_245, 55_438,
                    55_441, 55_907, 57_416]
        deck_data = @deck.by_cards card_ids, 813

        assert_equal 30, deck_data[:cardCount]
      end
    end
  end
end
