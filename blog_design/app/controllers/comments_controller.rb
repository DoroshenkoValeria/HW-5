class CommentsController < ApplicationController
  before_action :set_post

  def create
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user if respond_to?(:current_user) && current_user.present?

    if @comment.save
      redirect_to @post, notice: "Коментар додано. Він з'явиться після модерації."
    else
      redirect_to @post, alert: "Не вдалося додати коментар. Перевірте поля форми."
    end
  end

  def destroy
    @comment = @post.comments.find(params[:id])
    authorize_comment_owner
    @comment.destroy
    redirect_to @post, notice: "Коментар видалено."
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:post_id])
  end

  def authorize_comment_owner
    return unless respond_to?(:current_user)
    return if current_user == @comment.user || current_user&.admin?

    redirect_to @post, alert: "У вас немає дозволу на цю дію."
  end

  def comment_params
    params.require(:comment).permit(:author_name, :author_email, :content)
  end
end
