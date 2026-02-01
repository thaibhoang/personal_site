# frozen_string_literal: true

class CreateInquiries < ActiveRecord::Migration[7.1]
  def change
    create_table :inquiries do |t|
      t.string :name
      t.string :email
      t.string :title
      t.text :content
      t.string :phone

      t.timestamps
    end
  end
end
