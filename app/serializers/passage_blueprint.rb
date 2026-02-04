# frozen string literal

class PassageBlueprint < Blueprinter::Base
  field :content

  field :image do |passage|
    Rails.application.routes.url_helpers.rails_blob_url(passage.image, only_path: false) if passage.image.attached?
  end
end