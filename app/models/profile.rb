# frozen_string_literal: true

# profile model
class Profile < ApplicationRecord
  belongs_to :user
  has_many :social_links, dependent: :destroy

  has_one_attached :image do |image|
    image.variant :thumb, resize_to_limit: [100, 100]
  end
end
