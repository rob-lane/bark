# frozen_string_literal: true

module Nntp
  class Client
    def self.with_session(config: Configuration)
      connection = nil
      session = nil

      connection = ConnectionFactory.build(config: config)
      session = ShinyNntp::Session.new(connection)
      authenticate(session, config)

      yield session
    rescue ShinyNntp::ProtocolError => error
      raise Error, error.message
    ensure
      close_session(session, connection)
    end

    def self.authenticate(session, config)
      return unless config.username

      session.auth(config.username, config.password)
    end

    def self.close_session(session, connection)
      if session
        session.quit
      elsif connection&.socket
        connection.socket.close
      end
    rescue ShinyNntp::ProtocolError, IOError, SystemCallError
      connection&.socket&.close
    end

    private_class_method :authenticate, :close_session
  end
end
