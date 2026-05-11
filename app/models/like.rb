# app/models/like.rb
# Post likes model

class Like < ApplicationRecord
  belongs_to :post
  belongs_to :user, optional: true

  validates :post_id, presence: true
  validates :user_id, uniqueness: { scope: :post_id }, unless: -> { user_id.nil? }

  scope :by_user, ->(user) { where(user_id: user.id) if user.present? }
end
