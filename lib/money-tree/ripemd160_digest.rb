require "digest/rmd160"

module MoneyTree
  module Ripemd160Digest
    module_function

    def digest(data)
      if openssl_available?
        OpenSSL::Digest.digest("RIPEMD160", data)
      else
        Digest::RMD160.digest(data)
      end
    end

    def openssl_available?
      return @openssl_available if defined?(@openssl_available)

      @openssl_available = detect_openssl_available
    end

    def detect_openssl_available
      OpenSSL::Digest.digest("RIPEMD160", "")
      true
    rescue OpenSSL::Digest::DigestError
      false
    end
  end
end