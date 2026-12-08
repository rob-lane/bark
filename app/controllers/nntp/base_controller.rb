# frozen_string_literal: true

module Nntp
  class BaseController < ApplicationController
    include Pagy::Method

    ARTICLES_PER_PAGE = 25
    GROUPS_PER_PAGE = 50

    rescue_from Nntp::Error, ShinyNntp::ProtocolError do |error|
      Rails.logger.warn("[NNTP] #{error.message}")
      redirect_to nntp_groups_path, alert: error.message
    end

    rescue_from Nntp::ConfigurationError do |error|
      redirect_to root_path, alert: error.message
    end
  end
end
