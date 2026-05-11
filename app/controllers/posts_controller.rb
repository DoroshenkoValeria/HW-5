class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user, only: [:new, :create, :edit, :update, :destroy]

  def index
    @posts = Post.published
    @posts = @posts.where(category_id: params[:category]) if params[:category].present?
    @posts = @posts.search(params[:q]) if params[:q].present?
    @posts = paginate(@posts)
    @categories = Category.order(:name)
    @page_title = "Усі статті"
  end

  def show
    @page_title = @post.title
    @related_posts = @post.related_posts.limit(3)
    @comments = @post.comments.approved
    @post.increment!(:view_count)
  end

  def new
    @post = Post.new
    @page_title = "Створити статтю"
  end

  def create
    @post = Post.new(post_params)
    @post.author = current_user if respond_to?(:current_user) && current_user.present?

    if @post.save
      redirect_to @post, notice: "Статтю успішно створено."
    else
      @categories = Category.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page_title = "Редагування: #{@post.title}"
    authorize_post_owner
  end

  def update
    authorize_post_owner

    if @post.update(post_params)
      redirect_to @post, notice: "Статтю успішно оновлено."
    else
      @categories = Category.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize_post_owner
    title = @post.title
    @post.destroy
    redirect_to posts_url, notice: "Статтю '#{title}' видалено."
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:id])
  end

  def authorize_user
    return unless respond_to?(:user_signed_in?) && !user_signed_in?

    redirect_to new_user_session_path, alert: "Увійдіть у систему, щоб виконати цю дію."
  end

  def authorize_post_owner
    return unless respond_to?(:current_user)
    return if current_user == @post.author || current_user&.admin?

    redirect_to @post, alert: "У вас немає дозволу на цю дію."
  end

  def paginate(scope)
    if scope.respond_to?(:page)
      scope.page(params[:page]).per(10)
    else
      scope.limit(10)
    end
  end

  def post_params
    params.require(:post).permit(
      :title,
      :slug,
      :excerpt,
      :content,
      :category_id,
      :published,
      :published_at,
      :featured_image_url,
      tag_ids: []
    )
  end
end
