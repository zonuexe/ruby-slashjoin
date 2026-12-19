# frozen_string_literal: true

require 'pathname'
require 'uri'
require_relative 'slashjoin/version'

module Slashjoin
  URI_REGEXP = ::URI::RFC2396_PARSER.make_regexp.freeze

  refine ::String do
    def /(other)
      if Slashjoin::URI_REGEXP.match?(self)
        ::URI.join(self, other)
      else
        ::File.join(self, other)
      end
    end
  end

  refine ::URI::Generic do
    def /(other)
      ::URI.join(self, other)
    end
  end

  module Pathname
    refine ::String do
      def /(other)
        if Slashjoin::URI_REGEXP.match?(self)
          ::URI.join(self, other)
        else
          ::Pathname.new(self).join(other)
        end
      end
    end

    refine ::URI::Generic do
      def /(other)
        ::URI.join(self, other)
      end
    end
  end
end
