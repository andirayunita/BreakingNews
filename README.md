# BreakingNews

Breaking News is an application built with Swift, Programmatic UIKit, and the VIPER architecture pattern, powered by [NewsAPI](https://newsapi.org).

<img width="230" height="450" alt="Screenshot 2026-12-16 at 17 40 37" src="https://github.com/user-attachments/assets/f794059f-35c4-4c49-ae61-264c727569fa" />
<img width="230" height="450" alt="Screenshot 2026-12-16 at 17 40 46" src="https://github.com/user-attachments/assets/729492c0-aefe-49e0-9265-76a446b103e4" />
<img width="230" height="450" alt="Screenshot 2026-12-16 at 17 40 54" src="https://github.com/user-attachments/assets/18e5bc7d-2b3f-45c5-a0ac-2097a31c3bfd" />
<img width="230" height="450" alt="Screenshot 2026-12-16 at 17 41 46" src="https://github.com/user-attachments/assets/542ff865-590d-4779-b803-e4ea09349aa1" />

## Features

- **News Categories**: Browse available NewsAPI categories (`business`, `entertainment`, `general`, `health`, `science`, `sports`, `technology`).
- **News Sources**: View sources filtered by category.
- **News Articles**: View articles for a selected source.
- **Article Detail**: Full articles inside an in-app `WKWebView` with loading progress and error handling.

## Tech Stack & Architecture

- **Language**: Swift
- **UI**: Programmatic UIKit + [SnapKit](https://github.com/SnapKit/SnapKit) (no Storyboards/XIBs)
- **Architecture**: VIPER
- **Networking**: Native `URLSession` (`async/await` + `Codable`)
- **Image Loading**: [Kingfisher](https://github.com/onevcat/Kingfisher)
- **Web View**: `WebKit` (`WKWebView`)
- **Dependency Manager**: Swift Package Manager (SPM)
- **Testing**: `XCTest`

## Requirements

macOS with Xcode 16.0+, iOS 16.0+, and valid API key from https://newsapi.org

## Getting Started

1. **Clone the repository**
```bash
git clone https://github.com/andirayunita/BreakingNews.git
cd BreakingNews
```

2. **Configure your NewsAPI key**
Open `BreakingNews/Application/Secrets.xcconfig` and replace `YOUR_NEWSAPI_KEY_HERE` with your key from https://newsapi.org.

3. **Open and run in Xcode**
Open BreakingNews.xcodeproj. Then, select an iOS Simulator and press Cmd + R to run.
