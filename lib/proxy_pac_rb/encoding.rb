# frozen_string_literal: true

module ProxyPacRb
  # Encodes strings as UTF-8
  #
  # Note: inside of this module "Encoding" refers to the module itself, so
  # Ruby's encoding class needs to be addressed as "::Encoding".
  module Encoding
    # Return the string as UTF-8
    #
    # Binary strings - e.g. HTTP response bodies - are expected to contain UTF-8.
    def encode(string)
      return string.encode(::Encoding::UTF_8) unless string.encoding == ::Encoding::BINARY

      data = string.dup.force_encoding(::Encoding::UTF_8)
      raise ::Encoding::UndefinedConversionError, 'proxy.pac is not valid UTF-8' unless data.valid_encoding?

      data
    end
  end
end
