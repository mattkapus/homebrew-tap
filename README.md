<img src="https://raw.githubusercontent.com/tunnel-screensaver/tunnel-screensaver/main/docs/branding/tunnel-screensaver-logo.png" width="128" height="128" alt="Blue and violet wormhole logo">

# Homebrew tap for Tunnel Screensaver

Install Matthew Kapus’s prebuilt Tunnel Screensaver on an **Apple silicon Mac running macOS 27 or later**. The cask downloads the compiled screensaver and its Metal shaders from GitHub. You can install it without Xcode.

## Install

1. Quit System Settings. If you installed a copy from the ZIP or source formula, press **Shift-Command-G** in Finder and enter `~/Library/Screen Savers`. Move the older **Tunnel Screensaver.saver** to another folder to keep it as a backup.
2. In Terminal, add the tap and trust this cask once. If you already use this tap, run `brew update` first.

   ```sh
   brew tap tunnel-screensaver/tap
   brew trust --cask tunnel-screensaver/tap/tunnel-screensaver
   ```

3. Install the screensaver.

   ```sh
   brew install --cask tunnel-screensaver
   ```

4. Open **System Settings → Wallpaper → Screen Saver → Other** and select **Tunnel Screensaver**. Click **Options** to see it run.

If Homebrew reports that the cask exists in multiple taps, use the project tap explicitly.

```sh
brew install --cask tunnel-screensaver/tap/tunnel-screensaver
```

The build is locally signed and has no Apple notarization. If macOS asks for approval, follow the screensaver’s **Open Anyway** instructions. [macOS approval steps](https://github.com/tunnel-screensaver/tunnel-screensaver#if-macos-asks-for-approval)

## Update or remove

Close System Settings before updating or removing the screensaver.

Update to the latest version in the tap.

```sh
brew upgrade --cask tunnel-screensaver
```

Remove the cask-managed copy.

```sh
brew uninstall --cask tunnel-screensaver
```

## Build from source

The original formula builds version 1.0.0 locally using Xcode and its Metal Toolchain. [Source and manual build guide](https://github.com/tunnel-screensaver/tunnel-screensaver#build-the-screensaver)

```sh
brew install --formula tunnel-screensaver/tap/tunnel-screensaver
tunnel-screensaver-install
```
