# Homebrew tap for Tunnel Screensaver

Build and install Matthew Kapus’s Tunnel Screensaver for your macOS user account. The screensaver is built and signed locally on your Mac.

## Install

You’ll need Homebrew, an Apple silicon Mac running macOS 27 or later, Xcode 27.2 or later, and Xcode’s Metal Toolchain. Install the toolchain in **Xcode → Settings → Components**. [Apple’s Metal Toolchain instructions](https://developer.apple.com/documentation/xcode/downloading-and-installing-additional-xcode-components)

Close System Settings and run these two commands in Terminal.

```sh
brew install mattkapus/tap/tunnel-screensaver
tunnel-screensaver-install
```

Open **System Settings → Wallpaper → Screen Saver → Other** and select **Tunnel Screensaver**. The installer places the built bundle in `~/Library/Screen Savers`. An Apple Developer membership is unnecessary for a local build. [Screensaver source and manual build guide](https://github.com/mattkapus/tunnel-screensaver)

## Update or remove

After `brew upgrade tunnel-screensaver`, close System Settings and run `tunnel-screensaver-install` again.

To remove it, close System Settings and move **Tunnel Screensaver.saver** from `~/Library/Screen Savers` to the Trash. Run `brew uninstall tunnel-screensaver` to remove the Homebrew files.
