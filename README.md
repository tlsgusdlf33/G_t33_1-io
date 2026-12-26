# Build runner

This public repository contains only the GitHub Actions workflow that builds
the Android app. It contains no app source code, no signing keys, and no
passwords, and a guard step fails the build if any such file appears here.

The app source lives in a private repository and is checked out at build
time. Finished APK/AAB files are sent back to the private repository's
Releases; nothing is published from this repository.

The only other files here are the public privacy policy (`privacy.html`)
and `app-ads.txt`, served via GitHub Pages for the store listing and
AdMob verification. They contain no app source or secrets.
