# Homebrew tap for Check Engine SEO (formerly Docket SEO)

[Check Engine SEO](https://checkengineseo.com/?utm_source=github) audits a website for SEO problems on your own Mac. This tap installs the app.

**Price: 50% off, only $19.50 until December 24, then 33% off, only $26.13 until January 31.** One payment.

```sh
brew install --cask mattkerr09/docket/docket-seo
```

That taps this repository and installs the same signed, notarised app as the download on [checkengineseo.com/download/](https://checkengineseo.com/download/?utm_source=github). It works on Apple silicon and Intel Macs, macOS 12 or later.

The app updates itself from inside the app. This cask is kept at the current version so a fresh install starts there.

```sh
brew uninstall --cask docket-seo        # remove the app
brew uninstall --zap --cask docket-seo  # remove the app and the data and caches it made
```

The cask only downloads the release from [github.com/mattkerr09/docket-site](https://github.com/mattkerr09/docket-site/releases) and checks its SHA-256. Questions: support@checkengineseo.com.
