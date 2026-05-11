# Database Migrations Guide
# Копіюйте цих кода у вашу папку db/migrate/

## 1. Create Categories Table
# Файл: db/migrate/[TIMESTAMP]_create_categories.rb

class CreateCategories < ActiveRecord::Migration[7.0]
  def change
    create_table :categories do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :color

      t.timestamps
    end

    add_index :categories, :slug, unique: true
    add_index :categories, :name
  end
end


## 2. Create Posts Table
# Файл: db/migrate/[TIMESTAMP]_create_posts.rb

class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.string :slug, null: false
      t.text :excerpt
      t.text :content, null: false
      t.boolean :published, default: false
      t.datetime :published_at
      t.references :category, foreign_key: true
      t.references :author, foreign_key: { to_table: :users }
      t.integer :view_count, default: 0
      t.string :featured_image_url

      t.timestamps
    end

    add_index :posts, :slug, unique: true
    add_index :posts, :published
    add_index :posts, :published_at
    add_index :posts, :category_id
  end
end


## 3. Create Comments Table
# Файл: db/migrate/[TIMESTAMP]_create_comments.rb

class CreateComments < ActiveRecord::Migration[7.0]
  def change
    create_table :comments do |t|
      t.text :content, null: false
      t.string :author_name
      t.string :author_email
      t.boolean :approved, default: false
      t.references :post, null: false, foreign_key: true
      t.references :user, foreign_key: true

      t.timestamps
    end

    add_index :comments, :approved
    add_index :comments, :post_id
  end
end


## 4. Create Likes Table
# Файл: db/migrate/[TIMESTAMP]_create_likes.rb

class CreateLikes < ActiveRecord::Migration[7.0]
  def change
    create_table :likes do |t|
      t.references :post, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :likes, [:post_id, :user_id], unique: true
  end
end


## 5. Create Tags Table
# Файл: db/migrate/[TIMESTAMP]_create_tags.rb

class CreateTags < ActiveRecord::Migration[7.0]
  def change
    create_table :tags do |t|
      t.string :name, null: false
      t.string :slug, null: false

      t.timestamps
    end

    add_index :tags, :slug, unique: true
    add_index :tags, :name
  end
end


## 6. Create PostTags Join Table
# Файл: db/migrate/[TIMESTAMP]_create_post_tags.rb

class CreatePostTags < ActiveRecord::Migration[7.0]
  def change
    create_table :post_tags do |t|
      t.references :post, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end

    add_index :post_tags, [:post_id, :tag_id], unique: true
  end
end


## 7. Add Users Table (if not exists)
# Файл: db/migrate/[TIMESTAMP]_create_users.rb

class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :password_digest
      t.string :avatar_url
      t.text :bio
      t.boolean :admin, default: false

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end


## 8. Add Subscriptions Table (for newsletter)
# Файл: db/migrate/[TIMESTAMP]_create_subscriptions.rb

class CreateSubscriptions < ActiveRecord::Migration[7.0]
  def change
    create_table :subscriptions do |t|
      t.string :email, null: false
      t.boolean :active, default: true
      t.datetime :subscribed_at
      t.datetime :unsubscribed_at

      t.timestamps
    end

    add_index :subscriptions, :email, unique: true
    add_index :subscriptions, :active
  end
end


## Run Migrations

# Запустіть всі мігрування:
$ rails db:migrate

# Отмінити останню мігрування:
$ rails db:rollback

# Отмінити N мігрувань:
$ rails db:rollback STEP=3

# Скинути БД (development):
$ rails db:drop db:create db:migrate


## Seed Database

# db/seeds.rb

# Clear existing data
Category.delete_all
Post.delete_all
User.delete_all

# Create categories
tech = Category.create!(
  name: "Технологія",
  slug: "technology",
  description: "Статті про найновіші технологічні тренди",
  color: "#58a6ff"
)

design = Category.create!(
  name: "Дизайн",
  slug: "design",
  description: "Гайди та поради з дизайну",
  color: "#3fb950"
)

devops = Category.create!(
  name: "DevOps",
  slug: "devops",
  description: "Автоматизація та інфраструктура",
  color: "#f85149"
)

# Create admin user
admin = User.create!(
  name: "Admin",
  email: "admin@example.com",
  password: "password123",
  password_confirmation: "password123",
  admin: true
)

# Create sample posts
5.times do |i|
  Post.create!(
    title: "Статті #{i + 1}: #{['Rails 8.0', 'React 19', 'Docker', 'Kubernetes', 'PostgreSQL'][i]}",
    slug: "post-#{i + 1}",
    excerpt: "Коротке описання цікавої статті про розробку",
    content: "Повний контент статті з багатим текстом...\n\n" * 5,
    category: [tech, design, devops].sample,
    author: admin,
    published: true,
    published_at: (5 - i).days.ago,
    view_count: rand(100..1000)
  )
end

puts "✅ Database seeded successfully!"
puts "#{Category.count} categories created"
puts "#{Post.count} posts created"
puts "#{User.count} users created"
