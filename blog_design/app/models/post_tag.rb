# app/models/post_tag.rb
# Post and tag association model (join table)

class PostTag < ApplicationRecord
  belongs_to :post
  belongs_to :tag

  validates :post_id, :tag_id, presence: true
  validates :post_id, uniqueness: { scope: :tag_id }
end
