module Admin
  class PostsController < BaseController
    before_action :set_post, only: %i[show edit update]

    def index
      @posts = Post.order(:created_at)
    end

    def show
    end

    def edit
    end

    def update
      @post.update(post_params)

      if params[:form_update].present?
        render :show
      else
        redirect_to admin_posts_path
      end
    end

    private

    def set_post
      @post = Post.find(params[:id])
    end

    def post_params
      params.require(:post).permit(:title, :body, :published)
    end
  end
end
