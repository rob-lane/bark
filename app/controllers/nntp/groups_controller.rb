# frozen_string_literal: true

module Nntp
  class GroupsController < BaseController
    def index
      Nntp::Client.with_session do |session|
        names = session.list_groups.sort
        @pagy, @group_names = pagy(:offset, names, limit: GROUPS_PER_PAGE)
      end
    end

    def show
      @group_name = params[:name]

      Nntp::Client.with_session do |session|
        @group = session.group(@group_name)
      end
    end
  end
end
