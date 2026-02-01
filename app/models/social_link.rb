class SocialLink < ApplicationRecord
  belongs_to :profile

  has_one_attached :image do |image|
    image.variant :thumb, resize_to_linit: [100, 100]
  end
end
