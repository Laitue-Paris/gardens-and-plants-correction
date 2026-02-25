class AddFamilyToGarden < ActiveRecord::Migration[8.1]
  def change
    add_column :gardens, :family, :integer
  end
end
