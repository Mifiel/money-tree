require "openssl"

module MoneyTree
  module Ripemd160Digest
    module_function

    OPENSSL_RIPEMD_ERRORS = [
      OpenSSL::Digest::DigestError,
      OpenSSL::OpenSSLError,
      ArgumentError,
    ].freeze

    def digest(data)
      OpenSSL::Digest.digest("RIPEMD160", data)
    rescue *OPENSSL_RIPEMD_ERRORS
      ruby_digest(data)
    end

    def ruby_digest(data)
      require "digest/rmd160"
      ::Digest::RMD160.digest(data)
    end
  end
end
