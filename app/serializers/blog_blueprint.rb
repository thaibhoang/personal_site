class BlogBlueprint < Blueprinter::Base
  fields :title, :description, :minutes_read, :id, :time

  field :image do |blog|
    Rails.application.routes.url_helpers.rails_blob_url(blog.image, only_path: false) if blog.image.attached?
  end

  view :association do
    association :passages, blueprint: PassageBlueprint
  end
end