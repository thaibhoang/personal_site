class Project < ApplicationRecord
  belongs_to :user

  has_many :passages, as: :passagable, dependent: :destroy
  has_one_attached :image
end
