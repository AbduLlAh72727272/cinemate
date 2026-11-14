<p align="center"><img src="docs/readme-banner.svg" width="100%" alt="Cinemate: Discover movies, explore details, and save favourites." /></p>

<p align="center"><a href="#project-guide">Project guide</a> · <a href="https://github.com/abdullahwaseem-dev/cinemate/tree/main">Browse source</a> · <a href="https://github.com/abdullahwaseem-dev">Developer profile</a></p>

<a id="project-guide"></a>

# Cinemate — Flutter Movie Discovery App

A Flutter application for exploring movies with TMDB data. Browse trending, popular, and top-rated titles, inspect movie details and credits, and manage favourite selections.

## Features in the source

- Movie categories, search, details, credits, and video metadata.
- Provider-based state for movies, details, favourites, and authentication UI.
- Onboarding, login, signup, and password-recovery screens.
- Movie cards, loading states, and a dark visual theme.

## Run locally

Use a Flutter SDK compatible with [pubspec.yaml](pubspec.yaml).

```sh
git clone https://github.com/abdullahwaseem-dev/cinemate.git
cd cinemate
flutter pub get
flutter run
```

## Configuration and current scope

TMDB requests are implemented in [lib/services/tmdb_api_service.dart](lib/services/tmdb_api_service.dart). Review its authentication configuration before running against your own account; do not commit provider credentials. The repository needs credential-management cleanup before it is a suitable template for deployment.

The inspected authentication provider uses local storage and explicitly describes backend authentication as future integration. Login screens should not be treated as production authentication. Full offline browsing is also a separate requirement from image caching.

## Source map

| Area | Purpose |
| --- | --- |
| [lib/services/](lib/services/) | TMDB API integration |
| [lib/models/](lib/models/) | Movie, credit, detail, and video data |
| [lib/providers/](lib/providers/) | Screen state and local account behaviour |
| [lib/screens/](lib/screens/) | Browsing, categories, details, and account UI |
| [lib/widgets/](lib/widgets/) | Reusable presentation components |

## Verification

```sh
flutter analyze
flutter test
```

Also test valid and failed API requests, empty search results, favourite persistence, and trailer behaviour on the intended device. These checks were not executed during the README update.

## Credits

Movie data is provided through [TMDB](https://www.themoviedb.org/). This project is not endorsed or certified by TMDB. Review the provider's attribution and usage requirements before distribution.


---

## Author and project links

Built by [Muhammad Abdullah Waseem](https://github.com/abdullahwaseem-dev). [Portfolio](https://abdullah-waseem.vercel.app/) · [LinkedIn](https://www.linkedin.com/in/abdullahwaseem-dev/) · [Project enquiries](mailto:maw112266@gmail.com)

For a bug report, include the affected version, environment, reproduction steps, and expected behaviour in [Issues](https://github.com/abdullahwaseem-dev/cinemate/issues). If the project is useful to you, a star is appreciated.

**Reuse:** review [LICENSE](LICENSE) and any third-party terms before copying or adapting the project.

