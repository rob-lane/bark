# frozen_string_literal: true

class FakeNntpSocket
  attr_reader :closed

  def initialize(response_lines)
    @responses = response_lines.map { |line| line.end_with?("\r\n") ? line : "#{line}\r\n" }
    @closed = false
  end

  def write(_data)
  end

  def flush
  end

  def gets
    raise IOError, "closed" if @closed

    @responses.shift || raise("FakeNntpSocket: unexpected read")
  end

  def close
    @closed = true
  end
end
