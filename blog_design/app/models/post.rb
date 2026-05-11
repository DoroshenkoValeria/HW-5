# app/models/post.rb
# Blog post model

class Post < ApplicationRecord
  belongs_to :category
  belongs_to :author, class_name: 'User'
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags

  validates :title, :slug, :content, :excerpt, presence: true
  validates :slug, uniqueness: true

  scope :published, -> { where(published: true).order(published_at: :desc) }
  scope :draft, -> { where(published: false) }

  before_save :generate_slug

  def self.search(query)
    return all if query.blank?
    where("title ILIKE ? OR content ILIKE ? OR excerpt ILIKE ?", "%#{query}%", "%#{query}%", "%#{query}%")
  end

  def related_posts
    Post.where(category_id: category_id)
        .where.not(id: id)
        .published
        .limit(3)
  end

  def reading_time
    content_words = content.split.count
    minutes = (content_words / 200.0).ceil
    "#{minutes} хвилин" 
  end

  def likes_count
    likes.count
  end

  def comments_count
    comments.approved.count
  end

  private

  def generate_slug
    self.slug = title.parameterize if title.present?
  end
end
