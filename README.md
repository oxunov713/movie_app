# Movie App

Browse popular movies, search, and keep a watch list. Data comes from [The Movie Database (TMDB)](https://www.themoviedb.org/).

- Popular movies with pagination
- Search by title
- Movie details: poster, rating, overview, release date
- Watch list saved on the device with sqflite, so it works offline
- English and Uzbek

## Stack

Flutter, dio, sqflite, cached_network_image, connectivity_plus, shared_preferences.

```
lib/src/
  common/    API client, models, constants, localization, styles
  feature/   popular_movies, search, detail, watch_list
```

## Running

You need a free TMDB API key (themoviedb.org → Settings → API):

```bash
flutter pub get
flutter run --dart-define=TMDB_API_KEY=your_key
```
