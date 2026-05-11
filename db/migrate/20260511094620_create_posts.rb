class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :excerpt, null: false
      t.text :content, null: false
      t.boolean :published, default: false, null: false
      t.datetime :published_at
      t.references :category, null: false, foreign_key: true
      t.references :author, foreign_key: { to_table: :users }
      t.integer :view_count, default: 0, null: false
      t.string :featured_image_url

      t.timestamps
    end

    add_index :posts, :slug, unique: true
    add_index :posts, :published
    add_index :posts, :published_at
  end
end
