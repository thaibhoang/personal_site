class AddColumnTimeToBlog < ActiveRecord::Migration[7.1]
  def change
    add_column :blogs, :time, :datetime
  end
end
