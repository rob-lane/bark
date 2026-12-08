# frozen_string_literal: true

module Nntp
  # Shared NNTP server settings from ENV.
  # yEnc decoding uses RAPID_YENC_LIB (see shiny_nntp README / CMake build of rapidyenc).
  class Configuration
    class << self
      def host
        ENV.fetch("NNTP_HOST") do
          raise ConfigurationError, "NNTP_HOST is not set"
        end
      end

      def port
        ENV.fetch("NNTP_PORT", "119").to_i
      end

      def username
        ENV["NNTP_USERNAME"].presence
      end

      def password
        ENV["NNTP_PASSWORD"]
      end

      def tls?
        ActiveModel::Type::Boolean.new.cast(ENV.fetch("NNTP_TLS", "false"))
      end

      def read_timeout
        value = ENV["NNTP_READ_TIMEOUT"]
        return nil if value.blank?

        Float(value)
      end
    end
  end
end
