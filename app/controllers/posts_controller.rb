class PostsController < ApplicationController
  def index
    authorize Post
    @posts = policy_scope(Post).order(created_at: :desc)
    render json: @posts.map { |post| PostSerializer.call(post) }
  end

  def show
    authorize post
    render json: PostSerializer.call(post)
  end

  def create
    authorize Post
    @post = Post.create(post_params.merge(user: current_user))
    render json: PostSerializer.call(@post), status: :created
  end

  def update
    authorize post
    post.update!(post_params)
    render json: PostSerializer.call(post), status: :ok
  end

  def destroy
    authorize post
    post.destroy!
    head :no_content
  end

private

  def post_params
    params.require(:post).permit(
      :title, :content, :status, :published_at)
  end

  def post
    @post ||= Post.find_by(id: params[:id])
  end
end
