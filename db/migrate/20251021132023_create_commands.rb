class CreateCommands < ActiveRecord::Migration[8.0]
  def change
    create_table :commands do |t|
      t.references :technology, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.text :code
      t.string :category

      t.timestamps
    end
  end
end
