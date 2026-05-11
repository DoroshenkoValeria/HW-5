# app/controllers/pages_controller.rb
# Handles static and dynamic pages

class PagesController < ApplicationController
  def home
    @posts = Post.published.limit(6)
    @featured_post = Post.published.first
    @categories = Category.all.limit(4)
    
    render :home
  end

  def about
    @page_title = "Про блог"
    render :about
  end

  def contact
    @page_title = "Контакти"
    if request.post?
      # Handle contact form submission
      ContactMailer.contact_email(contact_params).deliver_later
      redirect_to root_path, notice: 'Ваше повідомлення відправлено!'
    end
    render :contact
  end

  private

  def contact_params
    params.require(:contact).permit(:name, :email, :subject, :message)
  end
end
