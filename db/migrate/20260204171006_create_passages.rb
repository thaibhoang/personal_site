class CreatePassages < ActiveRecord::Migration[7.1]
  def change
    create_table :passages do |t|
      t.string :passagable_type
      t.bigint :passagable_id
      t.text :content

      t.timestamps

      t.index [:passagable_type, :passagable_id]
    end
  end
end
