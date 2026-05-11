Comment.delete_all
Like.delete_all
PostTag.delete_all
Tag.delete_all
Post.delete_all
Category.delete_all
User.delete_all

admin = User.create!(
  name: "Редакція Dark Tech",
  email: "admin@darktech.local",
  admin: true,
  bio: "Команда, що публікує матеріали про Rails, frontend і сучасну веб-розробку."
)

categories = [
  { name: "Ruby on Rails", slug: "ruby-on-rails", description: "Матеріали про Rails, архітектуру та продуктивність.", color: "#0f766e" },
  { name: "Frontend", slug: "frontend", description: "UI, UX, CSS та взаємодія в браузері.", color: "#d97706" },
  { name: "DevOps", slug: "devops", description: "Інфраструктура, деплой та автоматизація.", color: "#b91c1c" }
].map { |attrs| Category.create!(attrs) }

tags = %w[Rails CRUD UI CSS Deploy].map do |name|
  Tag.create!(name: name, slug: name.parameterize)
end

sample_posts = [
  {
    title: "Як оформити CRUD у Rails без втрати дизайну",
    excerpt: "Практичний розбір того, як узгодити бекенд-логіку й готовий UI для index, show, new та edit.",
    content: "Цей матеріал показує, як перевести набір шаблонів у повноцінний Rails-проєкт.\n\nМи беремо єдиний стиль, виносимо спільні компоненти та підключаємо маршрути, контролери й моделі.",
    category: categories[0],
    featured_image_url: "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?auto=format&fit=crop&w=1200&q=80",
    published_at: 2.days.ago
  },
  {
    title: "Дизайн блогу: як зробити show-сторінку виразною",
    excerpt: "Розбираємо композицію сторінки статті, бокову панель, коментарі та навігацію між публікаціями.",
    content: "Show-сторінка має не просто показувати текст, а вести читача.\n\nДля цього ми використовуємо сильний заголовок, велику обкладинку, метаінформацію та блоки з пов'язаними матеріалами.",
    category: categories[1],
    featured_image_url: "https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1200&q=80",
    published_at: 1.day.ago
  },
  {
    title: "Що перевірити перед здачею навчального Rails-проєкту",
    excerpt: "Короткий чекліст, який допомагає довести демо-проєкт до стану, коли його не страшно показувати.",
    content: "Перед здачею важливо, щоб додаток не лише мав гарний код, а й запускався.\n\nПеревірте міграції, seeds, маршрути, наявність сторінок і узгодженість моделей зі схемою БД.",
    category: categories[2],
    featured_image_url: "https://images.unsplash.com/photo-1461749280684-dccba630e2f6?auto=format&fit=crop&w=1200&q=80",
    published_at: Time.current
  }
]

sample_posts.each_with_index do |attrs, index|
  post = Post.create!(
    attrs.merge(
      slug: attrs[:title].parameterize,
      content: "#{attrs[:content]}\n\nДодатковий абзац для демонстрації повного тексту статті.",
      published: true,
      author: admin,
      view_count: 150 + index * 75
    )
  )

  post.tags << tags.sample(2)

  Comment.create!(
    post: post,
    author_name: "Читач #{index + 1}",
    author_email: "reader#{index + 1}@example.com",
    content: "Дякую, дуже корисний матеріал для підготовки проєкту.",
    approved: true,
    status: :approved
  )

  Like.create!(post: post, user: admin)
end

puts "Seeds complete: #{Category.count} categories, #{Post.count} posts, #{Comment.count} comments."
