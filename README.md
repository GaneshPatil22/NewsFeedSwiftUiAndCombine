# NewsFeed — SwiftUI + Combine

A small iOS news-feed app written in SwiftUI with a Combine-driven networking layer. Built to keep modern-Swift muscle memory sharp.

## Stack

- Swift, SwiftUI
- Combine publishers for the data layer
- MVVM with Services + ViewModels + Models split
- URLSession via Combine's `dataTaskPublisher`

## Structure

```
NewsFeedSwiftUIAndCombines/
├── Models/         # News article structs, response wrappers
├── Services/       # News API service (Combine publishers)
├── ViewModels/     # @Published news-feed state
└── ContentView.swift
```

## Why it exists

Combine increasingly co-exists with async/await in production iOS codebases. This repo is a sandbox for keeping the Combine patterns (publishers, subscribers, operators, error handling) fresh.

## Run

Open `NewsFeedSwiftUIAndCombines.xcodeproj` in Xcode. No external dependencies.
