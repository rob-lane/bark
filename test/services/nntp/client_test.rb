# frozen_string_literal: true

require "test_helper"
require_relative "../../support/fake_nntp_socket"

class Nntp::ClientTest < ActiveSupport::TestCase
  test "with_session lists groups and closes the connection" do
    socket = FakeNntpSocket.new([
      "200 Welcome",
      "215 list follows",
      "comp.lang.ruby 1 1 1",
      "alt.test 0 0 0",
      ".",
      "205 Goodbye"
    ])
    connection = ShinyNntp::Connection.new(socket: socket)

    names = nil
    stub_class_method(Nntp::ConnectionFactory, :build, ->(**) { connection }) do
      Nntp::Client.with_session do |session|
        names = session.list_groups
      end
    end

    assert_equal %w[comp.lang.ruby alt.test], names
    assert socket.closed
  end

  test "wraps protocol errors" do
    socket = FakeNntpSocket.new([ "500 Failure" ])
    connection = ShinyNntp::Connection.new(socket: socket)

    stub_class_method(Nntp::ConnectionFactory, :build, ->(**) { connection }) do
      assert_raises(Nntp::Error) do
        Nntp::Client.with_session { |_session| flunk "should not yield" }
      end
    end

    assert socket.closed
  end
end
