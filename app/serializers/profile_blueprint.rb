# frozen_string_literal: true

class ProfileBlueprint < Blueprinter::Base
  fields :name, :description, :phone, :address

  field :image do |profile|
    Rails.application.routes.url_helpers.rails_blob_url(profile.image, only_path: false) if profile.image.attached?
  end

  view :social_links do
    association :social_links, blueprint: SocialLinkBlueprint
  end
end
