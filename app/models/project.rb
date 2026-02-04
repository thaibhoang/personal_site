class Project < ApplicationRecord
  has_many :passages, as: :passagable, dependent: :destroy
  has_one_attached :image
end
