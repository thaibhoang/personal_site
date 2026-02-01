# frozen_string_literal: true

class UserBlueprint < Blueprinter::Base
  fields :email

  view :profile do
    association :profile, blueprint: ProfileBlueprint, view: :social_links
  end
end
