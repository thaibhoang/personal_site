# frozen_string_literal: true

class UserBlueprint < Blueprinter::Base
  fields :email

  view :profile do
    association :profile, blueprint: ProfileBlueprint
  end
end
