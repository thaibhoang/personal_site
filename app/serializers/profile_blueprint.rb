# frozen_string_literal: true

class ProfileBlueprint < Blueprinter::Base
  fields :name, :description, :phone, :address
end
