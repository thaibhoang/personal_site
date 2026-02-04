class Passage < ApplicationRecord
    belongs_to :passagable, polymorphic: true

    has_one_attached :image
end
