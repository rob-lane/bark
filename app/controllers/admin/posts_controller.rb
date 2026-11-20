module Admin
  class PostsController < BaseController
    before_action :set_post, only: %i[show update]

    def index
      @posts = Post.order(:created_at)
    end

    def show
    end

    def update
      @post.update(post_params)
      redirect_to admin_posts_path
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
