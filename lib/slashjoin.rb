# frozen_string_literal: true

require 'pathname'
require 'uri'
require_relative 'slashjoin/version'

# Refinements that add the `/` operator for joining file paths or URI references.
module Slashjoin
  # Regular expression matching URI strings.
  URI_REGEXP = ::URI::RFC2396_PARSER.make_regexp.freeze

  refine ::String do
    # Join this string with another path segment or URI reference.
    # Uses `URI.join` when the receiver matches `URI_REGEXP`, otherwise `File.join`.
    # @param other — Path segment or URI reference to join.
    # @return The joined URI when the receiver matches `URI_REGEXP`, otherwise the joined path string.
    # @rbs other: string
    # @rbs return: String | URI::Generic
    def /(other)
      if Slashjoin::URI_REGEXP.match?(self)
        ::URI.join(self, other)
      else
        ::File.join(self, other)
      end
    end
  end

  refine ::URI::Generic do
    # Join this URI with another URI reference.
    # @param other — Relative or absolute URI reference to join.
    # @rbs other: string | URI::Generic
    # @rbs return: URI::Generic
    def /(other)
      ::URI.join(self, other)
    end
  end

  # Alternative refinements where non-URI string joining returns a `Pathname`.
  module Pathname
    refine ::String do
      # Join this string with another path segment or URI reference.
      # Uses `URI.join` when the receiver matches `URI_REGEXP`, otherwise `Pathname#join`.
      # @param other — Path segment or URI reference to join.
      # @return The joined URI when the receiver matches `URI_REGEXP`, otherwise the joined `Pathname`.
      # @rbs other: string
      # @rbs return: Pathname | URI::Generic
      def /(other)
        if Slashjoin::URI_REGEXP.match?(self)
          ::URI.join(self, other)
        else
          ::Pathname.new(self).join(other)
        end
      end
    end

    refine ::URI::Generic do
      # Join this URI with another URI reference.
      # @param other — Relative or absolute URI reference to join.
      # @rbs other: string | URI::Generic
      # @rbs return: URI::Generic
      def /(other)
        ::URI.join(self, other)
      end
    end
  end
end
