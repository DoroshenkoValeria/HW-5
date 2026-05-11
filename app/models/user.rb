class User < ApplicationRecord
  has_many :posts, foreign_key: "author_id", dependent: :nullify
  has_many :comments, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  def admin?
    !!self[:admin]
  end
end
