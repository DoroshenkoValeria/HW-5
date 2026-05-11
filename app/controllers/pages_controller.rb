class PagesController < ApplicationController
  def home
    @posts = Post.published.limit(6)
    @featured_post = Post.published.first
    @categories = Category.order(:name).limit(4)
    @page_title = "Dark Tech Blog"
  end

  def about
    @page_title = "Про блог"
  end

  def contact
    @page_title = "Контакти"
  end
end
