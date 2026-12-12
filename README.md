# AmneziaProxy

A local-first Telegram connectivity gateway for iOS.

## Current status

Version 0.1.0 is the initial native app scaffold:
- SwiftUI dashboard with graphite, violet and blue visual identity.
- Local network permission declaration.
- Initial service state model.
- GitHub Actions workflow to build an unsigned IPA artifact.

Important: this initial build is an app/UI and build-pipeline foundation. It does not yet implement a Telegram-compatible proxy or censorship-resilient upstream transport. Those components must be implemented and tested separately before this can be used as a proxy.

## Build

GitHub Actions runs on macos-15, generates the Xcode project with XcodeGen, builds for iOS, packages an unsigned IPA, and uploads it as an artifact.

Unsigned IPA installation may require signing or resigning through the user's own signing workflow.
