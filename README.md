# Dark Tech Blog

Навчальний Ruby on Rails проєкт блогу з AI-стилізованим інтерфейсом і CRUD для статей.

## Що реалізовано

- головна сторінка блогу
- сторінки `index`, `show`, `new`, `edit` для постів
- категорії, коментарі та вподобання
- єдиний фронтенд-стиль для всіх основних сторінок
- тестові дані через `db:seed`

## Як запустити

```bash
bundle install
bundle exec rails db:migrate
bundle exec rails db:seed
bundle exec rails server
```

Після запуску відкрийте:

`http://127.0.0.1:3000`

## Що перевірити

- `/` - головна сторінка
- `/posts` - список статей
- `/posts/new` - створення статті
- `/categories` - список категорій

## Технічні деталі

- Ruby `4.0.2`
- Rails `7.0.10`
- SQLite
