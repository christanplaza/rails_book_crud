class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.string :genre
      t.integer :year_published
      t.boolean :read, default: false

      t.timestamps
    end
  end
end
