# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # Adds a search method to an endpoint
    module Searchable
      ##
      # Fetch data based on search criteria
      #
      # @example
      #   BlizzardApi::Wow.realm.search do |search|
      #     search.where('name.en_US', %w[Azralon Nemesis]).order_by('id')
      #   end
      #
      # @param page [Integer] Page to return
      # @param page_size [Integer] Amount of items per page
      # @yieldparam search [SearchComposer] Add search criteria to it
      # @!macro request_options
      # @!macro response
      def search(page = 1, page_size = 100, **)
        search_options = SearchComposer.new(page, page_size)
        yield search_options if block_given?

        api_request("#{endpoint_uri(nil, :search)}?#{search_options.to_search_query}", **default_options, **)
      end
    end
  end
end
