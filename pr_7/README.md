# Практическая работа 7 — Моменты природы

Flutter-приложение «Фотоколлекция природы» с управлением состоянием HomePage через BLoC. В коллекции пять локальных пейзажей. Сохранено циклическое переключение кнопками и нажатием на фото; добавлена DetailPage с подробным описанием.

## Запуск на Android

Требуется установленный Flutter с Dart 3.13.4 или новее, совместимый с ограничением SDK в `pubspec.yaml`, и настроенный Android SDK.

Из корня репозитория:

```sh
cd pr_7
flutter create --platforms=android --project-name practical_work_7 .
flutter pub get
flutter run
```

`flutter create` добавляет стандартную платформенную обвязку. Исходники приложения уже находятся в `lib/`. Сгенерированные каталоги исключены из Git.

## Проверка и сборка

```sh
flutter analyze
flutter test
flutter build apk --debug
```

APK появится в `build/app/outputs/flutter-apk/app-debug.apk`.

## Структура

```text
lib/
  main.dart
  app/
    app.dart
    routes.dart
  models/
    nature_photo.dart
  data/
    nature_photos.dart
  pages/
    home/
      home_page.dart
      bloc/
        home_bloc.dart
        home_event.dart
        home_state.dart
    detail/
      detail_page.dart
assets/
  images/
  fonts/
  SOURCES.md
test/
  bloc/home_bloc_test.dart
  widget_test.dart
```

`NaturePhoto` — неизменяемая модель. `naturePhotos` — локальная коллекция `List<NaturePhoto>`. Внешний слой данных, API и база данных не подключены.

`LoadPhotos` переводит HomeBloc из `HomeInitial` в `HomeLoading`, затем в `HomeLoaded` либо `HomeError`. Демонстрационная задержка 400 мс позволяет увидеть индикатор загрузки. Кнопка «Повторить» снова отправляет `LoadPhotos`.

`NextPhoto`, `PreviousPhoto` и `SelectPhoto` изменяют выбранную фотографию в `HomeLoaded`. HomePage обновляется через `BlocBuilder` без `setState`. `BlocProvider` управляет временем жизни блока. DetailPage получает выбранный объект через аргумент маршрута `/detail`; возврат сохраняет текущий выбор.

В `test/` находятся 8 тестов BLoC и 6 тестов интерфейса: загрузка, ошибка и повторная попытка, циклическое переключение, выбор миниатюры, пустая коллекция, навигация и маленький экран с увеличенным текстом.

Источники фотографий и шрифта указаны в `assets/SOURCES.md`. Лицензия шрифта сохранена в `assets/fonts/LICENSE.txt`.
