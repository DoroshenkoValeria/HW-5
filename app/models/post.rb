class Post < ApplicationRecord
  belongs_to :category
  belongs_to :author, class_name: "User", optional: true
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags

  validates :title, :slug, :content, :excerpt, presence: true
  validates :slug, uniqueness: true

  attribute :view_count, :integer, default: 0

  scope :published, -> { where(published: true).order(published_at: :desc) }
  scope :draft, -> { where(published: false) }

  before_validation :generate_slug
  after_initialize :set_defaults

  def self.search(query)
    return all if query.blank?

    normalized_query = "%#{query.to_s.downcase}%"
    where(
      "LOWER(title) LIKE ? OR LOWER(content) LIKE ? OR LOWER(excerpt) LIKE ?",
      normalized_query,
      normalized_query,
      normalized_query
    )
  end

  def related_posts
    Post.where(category_id: category_id)
        .where.not(id: id)
        .published
        .limit(3)
  end

  def previous_post
    return unless published_at.present?

    Post.where("published_at < ?", published_at)
        .where(category_id: category_id, published: true)
        .order(published_at: :desc)
        .first
  end

  def next_post
    return unless published_at.present?

    Post.where("published_at > ?", published_at)
        .where(category_id: category_id, published: true)
        .order(published_at: :asc)
        .first
  end

  def reading_time
    minutes = (content.to_s.split.count / 200.0).ceil
    "#{[minutes, 1].max} хв читання"
  end

  def likes_count
    likes.count
  end

  def comments_count
    comments.approved.count
  end

  def to_param
    slug.presence || id.to_s
  end

  private

  def generate_slug
    self.slug = title.parameterize if title.present? && slug.blank?
  end

  def set_defaults
    self.view_count ||= 0
    self.published_at ||= Time.current if published && published_at.blank?
  end
end
