# Free Note

A multifunctional cross-platform note-taking app built with Flutter.

## Features

- ✅ **Markdown Support** - Write and preview notes with full Markdown support
- ✅ **AI Writing Assistant** - Get AI-powered writing suggestions, completions, and improvements
- ✅ **GitHub Sync** - Sync your notes across devices using GitHub repositories
- ✅ **Plugin System** - Extend functionality with community plugins
- ✅ **Multi-Language** - Support for 10+ languages
- ✅ **Dark Mode** - Beautiful dark theme for comfortable writing

## Screenshots

| Home Screen | Note Editor | AI Assistant |
|-------------|-------------|--------------|
| ![Home](screenshots/home.png) | ![Editor](screenshots/editor.png) | ![AI](screenshots/ai.png) |

## Getting Started

### Prerequisites

- Flutter SDK 3.0.0 or higher
- Dart SDK 3.0.0 or higher

### Installation

1. Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/free-note-Qclaw.git
cd free-note-Qclaw
```

2. Install dependencies
```bash
flutter pub get
```

3. Generate Hive adapters
```bash
flutter pub run build_runner build
```

4. Run the app
```bash
flutter run
```

## Building

### Android
```bash
flutter build apk --release
```

### Windows
```bash
flutter build windows --release
```

## Configuration

### AI Settings
1. Go to Settings > AI Settings
2. Enter your OpenAI API key
3. Select your preferred AI model

### GitHub Sync
1. Go to Sync tab
2. Enter your GitHub personal access token
3. Configure your repository and branch
4. Click Push to upload or Pull to download notes

## Plugins

Free Note supports a plugin system to extend functionality:

- **Theme Pack** - Additional color themes
- **LaTeX Support** - Mathematical equations
- **Mermaid Diagrams** - Flowcharts and diagrams
- **Code Highlight** - Syntax highlighting
- **Emoji Picker** - Quick emoji insertion
- **Word Count** - Real-time statistics
- **Export to PDF** - PDF export functionality
- **Voice Notes** - Audio transcription
- **Templates** - Pre-designed templates
- **Focus Mode** - Distraction-free writing

## Architecture

```
lib/
├── main.dart                 # App entry point
├── core/
│   ├── constants/           # App constants
│   └── theme/               # Theme definitions
├── features/
│   ├── ai/                  # AI assistant feature
│   ├── notes/               # Note management
│   ├── plugins/             # Plugin system
│   ├── settings/            # App settings
│   └── sync/                # GitHub sync
├── l10n/                    # Internationalization
├── models/                  # Data models
├── providers/               # State management
├── services/                # Business logic
├── utils/                   # Utilities
└── widgets/                 # Shared widgets
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Flutter Team for the amazing framework
- OpenAI for AI capabilities
- GitHub for sync functionality
