class Tag < ApplicationRecord
  has_many :post_tags, dependent: :destroy
  has_many :posts, through: :post_tags

  validates :name, presence: true, uniqueness: true

  before_validation :generate_slug

  scope :ordered, -> { order(name: :asc) }
  scope :popular, -> { joins(:post_tags).group("tags.id").order("COUNT(post_tags.id) DESC") }

  def self.find_or_create_by_name(name)
    find_or_create_by(name: name.strip)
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
