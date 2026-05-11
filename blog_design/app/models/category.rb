# app/models/category.rb
# Blog category model

class Category < ApplicationRecord
  has_many :posts, dependent: :nullify

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true

  before_save :generate_slug

  scope :with_posts, -> { where(id: Post.select(:category_id).distinct) }

  def self.search(query)
    return all if query.blank?
    where("name ILIKE ?", "%#{query}%")
  end

  def posts_count
    posts.published.count
  end

  private

  def generate_slug
    self.slug = name.parameterize if name.present?
  end
end
