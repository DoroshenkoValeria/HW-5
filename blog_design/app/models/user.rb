# app/models/user.rb
# User account model

class User < ApplicationRecord
  has_many :posts, foreign_key: 'author_id', dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :subscriptions, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  enum role: { user: 0, moderator: 1, admin: 2 }

  def admin?
    role == 'admin'
  end

  def moderator?
    role == 'moderator' || role == 'admin'
  end
end
