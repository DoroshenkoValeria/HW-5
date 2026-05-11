class LikesController < ApplicationController
  before_action :set_post
  before_action :authenticate_user!

  def create
    @like = @post.likes.build(user: current_user)

    if @like.save
      respond_to do |format|
        format.html { redirect_to @post, notice: "Дякуємо за вподобання." }
        format.json { render json: { likes_count: @post.likes_count } }
      end
    else
      respond_to do |format|
        format.html { redirect_to @post, alert: "Не вдалося додати вподобання." }
        format.json { render json: { error: "Не вдалося додати вподобання" }, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @like = @post.likes.find_by(user: current_user)
    @like&.destroy

    respond_to do |format|
      format.html { redirect_to @post, notice: "Вподобання прибрано." }
      format.json { render json: { likes_count: @post.likes_count } }
    end
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:post_id])
  end

  def authenticate_user!
    return unless respond_to?(:user_signed_in?) && !user_signed_in?

    redirect_to new_user_session_path, alert: "Увійдіть у систему, щоб поставити вподобання."
  end
end
