class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name
      t.integer :score
      t.integer :games
      t.integer :wins
      t.integer :loss

      t.timestamps
    end
  end
end
