# frozen string literal

class ProjectBlueprint < Blueprinter::Base
  fields :title, :description, :id
  field :image do |project|
    Rails.application.routes.url_helpers.rails_blob_url(project.image, only_path: false) if project.image.attached?
  end

  view :association do
    association :passages, blueprint: PassageBlueprint
  end
end