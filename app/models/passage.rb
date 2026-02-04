class Passage < ApplicationRecord
    belongs_to :passagable, polymorphic: true
end
