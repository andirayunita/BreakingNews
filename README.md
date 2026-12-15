# BreakingNews

Breaking News is an application built with Swift, Programmatic UIKit, and the VIPER architecture pattern, powered by [NewsAPI](https://newsapi.org).

## Features

- **News Categories**: Browse available NewsAPI categories (`business`, `entertainment`, `general`, `health`, `science`, `sports`, `technology`).
- **News Sources**: View sources filtered by category.
- **News Articles**: View articles for a selected source.
- **Article Detail**: Read full articles inside an in-app `WKWebView` with loading progress and error handling.

## Tech Stack & Architecture

- **Language**: Swift
- **UI**: Programmatic UIKit + [SnapKit](https://github.com/SnapKit/SnapKit) (no Storyboards/XIBs)
- **Architecture**: VIPER
- **Networking**: Native `URLSession` (`async/await` + `Codable`)
- **Image Loading**: [Kingfisher](https://github.com/onevcat/Kingfisher)
- **Web View**: `WebKit` (`WKWebView`)
- **Dependency Manager**: Swift Package Manager (SPM)
- **Testing**: `XCTest` / `Swift Testing`

## Requirements

macOS with Xcode 16.0+, iOS 16.0+, and valid API key from https://newsapi.org

## Getting Started

1. **Clone the repository**
```bash
git clone https://github.com/andirayunita/BreakingNews.git
cd BreakingNews

2. Configure your NewsAPI key
Copy the example config file and replace the placeholder with your NewsAPI key:
	cp Secrets.xcconfig.example Secrets.xcconfig
Edit Secrets.xcconfig:
	NEWS_API_KEY = your_newsapi_key_here

3. Open and run in Xcode
Open BreakingNews.xcodeproj. Wait for Swift Package Manager to resolve SnapKit and Kingfisher. Then, select an iOS Simulator and press Cmd + R to run, or Cmd + U to run unit tests
