# frozen_string_literal: true

module Nntp
  class Overview
    class << self
      def fetch(session, group, range)
        capabilities = session.capabilities

        if capability?(capabilities, "OVER")
          group.over(range)
        elsif capability?(capabilities, "XOVER")
          group.xover(range)
        else
          raise Error, "This NNTP server does not advertise OVER or XOVER."
        end
      end

      private

      def capability?(lines, name)
        prefix = /\A#{Regexp.escape(name)}\b/i
        lines.any? { |line| line.match?(prefix) }
      end
    end
  end
end
