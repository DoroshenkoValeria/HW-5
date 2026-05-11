# Dark Tech Blog - Setup & Integration Guide

## 📋 Огляд проекту

Це повний дизайн та фронтенд головної сторінки блогу з темною темою (dark theme) для інтеграції в Ruby on Rails проект.

## 🎨 Структура файлів

```
blog_design/
├── views/
│   ├── index.html.erb          # Головна сторінка блогу
│   ├── _header.html.erb        # Партіал header
│   └── _footer.html.erb        # Партіал footer
├── assets/
│   ├── stylesheets/
│   │   └── blog.css            # Стилі (темна тема)
│   └── javascripts/
│       └── blog.js             # Функціональність
├── config/
│   └── routes.rb               # Rails маршути
├── app/
│   ├── controllers/
│   │   ├── pages_controller.rb # Контролер сторінок
│   │   └── posts_controller.rb # Контролер постів
│   ├── models/
│   │   ├── post.rb             # Модель поста
│   │   └── category.rb         # Модель категорії
│   └── views/
│       └── layouts/
│           └── application.html.erb  # Layout
└── SETUP.md                     # Цей файл
```

## 🚀 Встановлення

### 1. Додайте файли до вашого Rails проекту

```bash
# Скопіюйте всі файли з blog_design до вашого Rails проекту
cp -r blog_design/* /шлях/до/вашого/rails_project/
```

### 2. Оновіть Gemfile

```ruby
# Gemfile
gem 'rails', '~> 7.0.0'
gem 'puma', '~> 5.0'
gem 'sass-rails', '>= 6'
gem 'webpacker', '~> 5.0'
gem 'turbolinks', '~> 5'
gem 'jbuilder', '~> 2.7'
gem 'sqlite3', '~> 1.4'
gem 'pagy'  # для пагінації

group :development, :test do
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
end
```

### 3. Встановіть залежності

```bash
bundle install
```

### 4. Створіть бази даних

```bash
# Мігрування для моделей
rails db:create
rails db:migrate
```

## 📦 Необхідні мігрування

Створіть ці мігрування:

### Create Categories

```bash
rails generate model Category name:string slug:string:uniq description:text
```

### Create Posts

```bash
rails generate model Post title:string slug:string:uniq excerpt:text content:text published:boolean published_at:datetime category:references author:references view_count:integer
```

### Create Comments

```bash
rails generate model Comment content:text author_name:string author_email:string approved:boolean post:references
```

### Create Likes

```bash
rails generate model Like post:references user:references
```

### Create Tags

```bash
rails generate model Tag name:string slug:string:uniq
rails generate model PostTag post:references tag:references
```

## 🎯 Особливості

### 1. **Темна тема (Dark Theme)**
- Сучасний, стильний дизайн
- Зручний для читання текстів
- Адаптивний (responsive)

### 2. **Функціональність**

#### Header
- Логотип блогу
- Навігація
- Перемикач теми (dark/light)

#### Hero Section
- Вітальний текст
- Поле пошуку

#### Featured Post
- Видатна стаття
- Велике зображення
- Повна інформація про статтю

#### Posts Grid
- Сітка карток статей (2 колони на desktop)
- Категорія статті
- Метадані (автор, дата)
- Лайки та коментарії

#### Sidebar
- **Категорії** - списки всіх категорій
- **Гарячі статті** - топ 5 популярних постів
- **Підписка** - форма для підписки на новини
- **Теги** - хмара тегів

#### Footer
- Навігаційні посилання
- Соціальні мережі
- Авторські права

### 3. **JavaScript функціональність**

```javascript
// Фільтрація статей по категоріям
// Перемикання теми (dark/light)
// Плавна прокрутка (smooth scroll)
// Система повідомлень (notifications)
// Інтерактивні елементи (лайки, пошук)
// Відслідження показників продуктивності
```

## 📱 Адаптивність

Дизайн адаптивний під:
- Desktop (1400px+)
- Tablet (768px - 1024px)
- Mobile (до 480px)

## 🎨 Кольорова схема (Темна тема)

```
Основний фон:         #0d1117 (Dark)
Вторинний фон:        #161b22 (Darker)
Третинний фон:        #21262d (Dark Gray)
Текст (основний):     #e6edf3 (White)
Текст (вторинний):    #8b949e (Gray)
Акцент:               #58a6ff (Blue)
```

## 💻 Інтеграція з Rails

### 1. Routes

Основні маршути вже налаштовані в `config/routes.rb`:

```ruby
root 'pages#home'
get 'posts', to: 'posts#index'
get 'posts/:id', to: 'posts#show'
get 'categories', to: 'categories#index'
```

### 2. Controllers

#### PagesController
- `home` - головна сторінка блогу
- `about` - про блог
- `contact` - форма контактів

#### PostsController
- `index` - список всіх постів
- `show` - окрема стаття

### 3. Models

#### Post
- `belongs_to :category`
- `belongs_to :author` (User)
- `has_many :comments`
- `has_many :likes`

#### Category
- `has_many :posts`

#### Comment
- `belongs_to :post`

#### Like
- `belongs_to :post`
- `belongs_to :user`

### 4. Views

Основний вид: `app/views/pages/home.html.erb`

Включає партіали:
- `_header.html.erb` - header
- `_footer.html.erb` - footer

## 🔍 SEO Optimization

- Meta теги для соціальних мереж (Open Graph)
- Семантичні HTML теги
- Структуроване мікроданні (schema.org)
- Оптимізовані заголовки та опису

## 🔐 Безпека

- CSRF protection (вбудований в Rails)
- Content Security Policy (CSP)
- Валідація на сервері та клієнті

## 📊 Performance

- CSS мініфікований та оптимізований
- JavaScript без залежностей (vanilla JS)
- Lazy loading для зображень (можна додати)
- Кеширування (можна налаштувати)

## 🌐 Запуск локально

```bash
# Запустіть Rails сервер
rails server

# Відкрийте браузер
open http://localhost:3000
```

## 📝 Приклади контенту

Для тестування додайте тестові дані:

```ruby
# db/seeds.rb

# Створіть категорії
tech = Category.create!(name: "Технологія", slug: "technology")
design = Category.create!(name: "Дизайн", slug: "design")

# Створіть автора
author = User.create!(
  name: "Admin",
  email: "admin@example.com",
  password: "password"
)

# Створіть пости
Post.create!(
  title: "Rails 8.0 новые функции",
  slug: "rails-8-new-features",
  excerpt: "Обзор новых возможностей в Rails 8.0",
  content: "Полное описание...",
  category: tech,
  author: author,
  published: true,
  published_at: Time.current
)
```

Запустіть seeds:
```bash
rails db:seed
```

## 🛠️ Подальші вулучення

1. **Коментарі на модерації** - додати адмін-панель
2. **Рейтинг постів** - система оцінок
3. **Соціальний шеринг** - кнопки поділу в соцмережі
4. **Email підписка** - інтеграція з сервісами розсилки
5. **Темний режим** - повна підтримка системних налаштувань
6. **Пошук з автодополненням** - Elasticsearch або Algolia
7. **CDN для зображень** - AWS S3 або Cloudinary
8. **Analytics** - Google Analytics або Plausible

## 📞 Підтримка

Для запитань або помилок:
1. Перевірте консоль браузера (F12)
2. Перевірте Rails логи (log/development.log)
3. Переконайтеся, що всі мігрування пройшли успішно

## 📄 Ліцензія

MIT License - вільно використовуйте та модифікуйте код.

---

**Створено:** May 10, 2026
**Версія:** 1.0
**Автор:** Dark Tech Blog Team
