# frozen_string_literal: true

module Nntp
  class ArticlesController < BaseController
    before_action :set_group_name

    def index
      @page = [params[:page].to_i, 1].max

      Nntp::Client.with_session do |session|
        @group = session.group(@group_name)
        low, high = article_range_for_page(@group, @page)
        @has_newer = @page > 1
        @has_older = low.present? && low > @group.min_id

        @articles = if low
                      Nntp::Overview.fetch(session, @group, low..high).reverse
                    else
                      []
                    end
      end
    end

    def show
      @article_number = Integer(params[:number])

      Nntp::Client.with_session do |session|
        session.group(@group_name)
        @article = session.current_group.article(@article_number)
        raise Error, "No article ##{@article_number} in #{@group_name}." if @article.nil?
      end
    end

    private

    def set_group_name
      @group_name = params[:group_name]
    end

    def article_range_for_page(group, page)
      high = group.max_id - (page - 1) * ARTICLES_PER_PAGE
      return [nil, nil] if high < group.min_id

      low = [group.min_id, high - ARTICLES_PER_PAGE + 1].max
      [low, high]
    end
  end
end