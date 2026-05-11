class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user, optional: true

  validates :content, presence: true
  validates :author_name, :author_email, presence: true, if: :anonymous?

  enum status: { pending: 0, approved: 1, rejected: 2 }, _prefix: true

  scope :approved, -> { where(approved: true) }
  scope :pending_review, -> { where(approved: false) }

  def anonymous?
    user_id.blank?
  end

  def author_name
    user&.name || self[:author_name]
  end

  def author_email
    user&.email || self[:author_email]
  end
end
