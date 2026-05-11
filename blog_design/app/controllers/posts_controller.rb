# app/controllers/posts_controller.rb
# Handles blog post listing and display

class PostsController < ApplicationController
  before_action :set_post, only: [:show]

  def index
    @posts = Post.published
    @posts = @posts.where(category_id: params[:category]) if params[:category].present?
    @posts = @posts.search(params[:q]) if params[:q].present?
    @posts = @posts.page(params[:page]).per(10)
    
    @page_title = "Всі статті"
    render :index
  end

  def show
    @page_title = @post.title
    @related_posts = @post.related_posts.limit(3)
    @comments = @post.comments.approved
    
    render :show
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:id])
  end
end
