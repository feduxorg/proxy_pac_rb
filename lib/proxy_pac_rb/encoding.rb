# frozen_string_literal: true

module ProxyPacRb
  # Encodes strings as UTF-8
  #
  # Note: inside of this module "Encoding" refers to the module itself, so
  # Ruby's encoding class needs to be addressed as "::Encoding".
  module Encoding
    # Return the string as UTF-8
    #
    # Binary strings - e.g. HTTP response bodies - and US-ASCII strings - e.g.
    # files read in the C locale - are expected to contain UTF-8.
    def encode(string)
      data = string
      data = string.dup.force_encoding(::Encoding::UTF_8) if [::Encoding::BINARY, ::Encoding::US_ASCII].include?(string.encoding)
      raise ::Encoding::UndefinedConversionError, 'proxy.pac is not valid UTF-8' unless data.valid_encoding?

      data.encode(::Encoding::UTF_8)
    end
  end
end
