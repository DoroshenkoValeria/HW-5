class CategoriesController < ApplicationController
  def index
    @categories = Category.with_posts.order(name: :asc)
    @page_title = "Усі категорії"
  end

  def show
    @category = Category.find_by!(slug: params[:id])
    @posts = paginate(@category.posts.published.order(published_at: :desc))
    @page_title = @category.name
  end

  private

  def paginate(scope)
    if scope.respond_to?(:page)
      scope.page(params[:page]).per(10)
    else
      scope.limit(10)
    end
  end
end
