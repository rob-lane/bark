class UserProfile < ApplicationRecord
  ALLOWED_PROFILE_PICTURE_TYPES = %w[image/jpeg image/png image/gif image/webp].freeze

  belongs_to :user

  has_one_attached :profile_picture

  validates :user, uniqueness: true
  validate :profile_picture_is_an_image

  private

  def profile_picture_is_an_image
    return unless profile_picture.attached?
    return if ALLOWED_PROFILE_PICTURE_TYPES.include?(profile_picture.content_type)

    errors.add(:profile_picture, "must be a JPEG, PNG, GIF, or WebP image")
  end
end
