class PagesController < ApplicationController
  def home
    @posts = Post.published.limit(6)
    @featured_post = Post.published.first
    @categories = Category.order(:name).limit(4)
    @page_title = "Dark Tech Blog"
  end

  def about
    @page_title = "Про блог"
    render :about
  end

  def contact
    @page_title = "Контакти"
    if request.post?
      ContactMailer.contact_email(contact_params).deliver_later
      redirect_to root_path, notice: "Ваше повідомлення відправлено."
    end
    render :contact
  end

  private

  def contact_params
    params.require(:contact).permit(:name, :email, :subject, :message)
  end
end
