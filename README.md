# Rick and Morty Characters

Мобильное приложение на Flutter для просмотра персонажей сериала "Рик и Морти" с возможностью добавлять их в избранное.

## Функционал

- Загрузка списка персонажей с публичного API
- Пагинация (подгрузка при скролле)
- Добавление/удаление из избранного
- Сохранение избранного локально (SharedPreferences)
- Два экрана: "Персонажи" и "Избранное"
- Навигация через BottomNavigationBar

## Технологии

- Flutter
- Dart
- REST API (rickandmortyapi.com)
- SharedPreferences
- HTTP

## Запуск

```bash
flutter pub get
flutter run -d chrome