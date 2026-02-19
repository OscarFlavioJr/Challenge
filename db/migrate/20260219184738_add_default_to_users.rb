class AddDefaultToUsers < ActiveRecord::Migration[8.0]
  def change
    change_column :users, :score, :integer, default: 0, null: false
    change_column :users, :games, :integer, default: 0, null: false
    change_column :users, :wins,  :integer, default: 0, null: false
    change_column :users, :loss,  :integer, default: 0, null: false
  end
end
