# Homebrew tap for Tunnel Screensaver

Install Matthew Kapus’s prebuilt Tunnel Screensaver on an **Apple silicon Mac running macOS 27 or later**. The cask downloads the compiled screensaver and its Metal shaders from GitHub. You can install it without Xcode.

## Install

1. Close System Settings. If you installed Tunnel Screensaver from a ZIP or the source formula, use Finder to move that copy of **Tunnel Screensaver.saver** out of `~/Library/Screen Savers` before installing the cask.
2. In Terminal, run:

   ```sh
   brew install --cask mattkapus/tap/tunnel-screensaver
   ```

3. Open **System Settings → Wallpaper → Screen Saver → Other** and select **Tunnel Screensaver**. Click **Options** to see it run.

The build is locally signed and has no Apple notarization. If macOS asks for approval, follow the screensaver’s **Open Anyway** instructions. [macOS approval steps](https://github.com/mattkapus/tunnel-screensaver#if-macos-asks-for-approval)

## Update or remove

Close System Settings before updating or removing the screensaver.

Update to the latest version in the tap.

```sh
brew upgrade --cask mattkapus/tap/tunnel-screensaver
```

Remove the cask-managed copy.

```sh
brew uninstall --cask tunnel-screensaver
```

## Build from source

The original formula builds version 1.0.0 locally using Xcode and its Metal Toolchain. [Source and manual build guide](https://github.com/mattkapus/tunnel-screensaver#build-the-screensaver)

```sh
brew install --formula mattkapus/tap/tunnel-screensaver
tunnel-screensaver-install
```
