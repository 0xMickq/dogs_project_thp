class AddNameToCity < ActiveRecord::Migration[8.0]
  def change
    add_column :cities, :name, :string
  end
end
