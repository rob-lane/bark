# frozen_string_literal: true

require "test_helper"

module Nntp
  class GroupsControllerTest < ActionDispatch::IntegrationTest
    include Devise::Test::IntegrationHelpers

    setup do
      sign_in users(:one)
    end

    test "should get index" do
      fake_session = Object.new
      fake_session.define_singleton_method(:list_groups) { %w[alt.test comp.lang.ruby] }

      stub_class_method(Nntp::Client, :with_session, ->(&block) { block.call(fake_session) }) do
        get nntp_groups_url
      end

      assert_response :success
      assert_match "alt.test", response.body
      assert_match "comp.lang.ruby", response.body
    end
  end
end
