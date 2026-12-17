# frozen_string_literal: true

module BlizzardApi
  module Wow
    ##
    # Builds the query string for search endpoints. Yielded by {Searchable#search}.
    class SearchComposer
      # @return [Array<String>] Encoded filters
      attr_accessor :fields
      # @return [Array<String>] Sort fields
      attr_accessor :order
      # @return [Integer] Page to return
      attr_accessor :page
      # @return [Integer] Amount of items per page
      attr_accessor :page_size

      ##
      # @param page [Integer] Page to return
      # @param page_size [Integer] Amount of items per page
      def initialize(page, page_size)
        self.page = page
        self.page_size = page_size
        self.fields = []
        self.order = []
      end

      ##
      # Filters by a field
      #
      # @example
      #   search.where('name.en_US', 'Azralon')          # equal to
      #   search.where('id', [1, 2, 3])                  # any of
      #   search.where('level', min: 10, max: 20)        # range, inclusive by default
      #
      # @param field [String] Field name
      # @param value [String, Integer, Array<String, Integer>, Hash] A value, a list of accepted values or a range
      # @option value [Integer] :min Range start
      # @option value [Integer] :max Range end
      # @option value [Symbol] :mode Range mode, :inclusive (default) or :exclusive
      # @return [SearchComposer] self, for chaining
      def where(field, value)
        fields.push "#{field}=#{URI.encode_www_form_component(resolve_value(value))}"
        self
      end

      ##
      # Excludes results by a field. Takes the same arguments as {#where}
      #
      # @param field [String] Field name
      # @param value [String, Integer, Array<String, Integer>, Hash] A value, a list of rejected values or a range
      # @return [SearchComposer] self, for chaining
      def where_not(field, value)
        fields.push "#{field}!=#{URI.encode_www_form_component(resolve_value(value))}"
        self
      end

      ##
      # Adds a sort field
      #
      # @param field [String] Field name
      # @param mode [Symbol] :asc or :desc
      # @return [SearchComposer] self, for chaining
      # @raise [ArgumentError] When the mode is invalid
      def order_by(field, mode = :asc)
        raise ArgumentError, 'Invalid order mode.' unless %i[asc desc].include? mode

        order.push "#{field}:#{mode}"
        self
      end

      ##
      # @return [String] The query string for the search endpoint
      def to_search_query
        query_string = "_page=#{page}&_pageSize=#{page_size}"
        query_string += "&#{fields.join('&')}" unless fields.empty?
        query_string += "&orderby=#{order.join(',')}" unless order.empty?
        query_string
      end

      protected

      def resolve_value(value)
        case value
        in Array then value.join('||')
        in Hash then resolve_hash(value)
        else value.to_s
        end
      end

      def resolve_hash(value)
        min = value.fetch(:min, '')
        max = value.fetch(:max, '')
        value.fetch(:mode, :inclusive) == :inclusive ? "[#{min},#{max}]" : "(#{min},#{max})"
      end
    end
  end
end
