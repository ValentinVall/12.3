# ShopMaster - Web Deployment

This directory contains the web build configuration for the ShopMaster Flutter application.

## Files

- **index.html** - Main HTML entry point for the web application
- **manifest.json** - PWA (Progressive Web App) manifest configuration
- **styles.css** - Global styles for web presentation
- **splash/style.css** - Splash screen styling
- **icons/** - Application icons for different sizes and purposes

## Building for Web

```bash
flutter build web
```

## Running on Web

```bash
flutter run -d web
```

## Serving Locally

```bash
flutter run -d web --web-renderer html  # or canvaskit
```

## PWA Features

The application is configured as a Progressive Web App with:
- Installable to home screen
- Offline support via service workers
- App manifest for customization
- Responsive design for all screen sizes

## Web Performance

- Optimized for mobile and desktop browsers
- Responsive UI using Material Design 3
- Touch-friendly interface
- Fast loading times with asset optimization
