class SocialLinkBlueprint < Blueprinter::Base
  field :link

  field :image do |link|
    Rails.application.routes.url_helpers.rails_blob_url(link.image, only_path: false) if link.image.attached?
  end
end
