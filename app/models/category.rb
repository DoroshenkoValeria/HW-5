class Category < ApplicationRecord
  has_many :posts, dependent: :nullify

  validates :name, :slug, presence: true
  validates :slug, uniqueness: true

  before_validation :generate_slug

  scope :with_posts, -> { where(id: Post.select(:category_id).distinct) }

  def self.search(query)
    return all if query.blank?

    where("LOWER(name) LIKE ?", "%#{query.to_s.downcase}%")
  end

  def posts_count
    posts.published.count
  end

  def to_param
    slug.presence || id.to_s
  end

  private

  def generate_slug
    self.slug = name.parameterize if name.present? && slug.blank?
  end
end
