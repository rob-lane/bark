# frozen_string_literal: true

require "socket"

module Nntp
  class ConnectionFactory
    def self.build(config: Configuration)
      socket = build_socket(config)
      ShinyNntp::Connection.new(socket: socket)
    end

    def self.build_socket(config)
      tcp = TCPSocket.new(config.host, config.port)
      tcp.read_timeout = config.read_timeout if config.read_timeout

      return tcp unless config.tls?

      require "shiny_nntp/ssl_connection"
      ShinyNntp::TLSConnection.wrap(tcp, hostname: config.host)
    end

    private_class_method :build_socket
  end
end
