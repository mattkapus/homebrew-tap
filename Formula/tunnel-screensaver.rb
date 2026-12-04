class TunnelScreensaver < Formula
  desc "Procedural wormhole and underground tunnel screensaver"
  homepage "https://github.com/tunnel-screensaver/tunnel-screensaver"
  url "https://github.com/tunnel-screensaver/tunnel-screensaver/archive/refs/tags/v1.0.0.tar.gz"
  version "1.0.0"
  sha256 "304f2b79cf5b41b9922917a7b40ca455e63645674138cb58c6e0c6b1899cfb6c"
  license "MIT"

  depends_on xcode: ["27.2", :build]
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    (libexec/"source").install "Tunnel Screensaver.xcodeproj", "Tunnel Screensaver",
                               "Screen Saver", "Screen Saver-Info.plist", "Shared", "LICENSE"

    installer = bin/"tunnel-screensaver-install"
    installer.write "#!/bin/bash\nsource_root=#{(opt_prefix/"libexec/source").to_s.shellescape}\n" + <<~'SHELL'
      set -euo pipefail

      if (( $# > 1 )); then
        printf 'Usage: %s [installation folder]\n' "$0" >&2
        exit 2
      fi
      directory="${1:-$HOME/Library/Screen Savers}"
      /bin/mkdir -p -- "$directory"
      directory="$(cd -- "$directory" && /bin/pwd -P)"
      destination="$directory/Tunnel Screensaver.saver"
      lock="$directory/.tunnel-screensaver-install.lock"
      if ! /bin/mkdir -- "$lock"; then
        printf 'Could not reserve the installation folder: %s\n' "$directory" >&2
        exit 1
      fi

      work=
      stage=
      installed=0
      cleanup() {
        if [[ -n "$work" ]]; then
          /bin/rm -rf -- "$work"
        fi
        if [[ -n "$stage" ]]; then
          if [[ "$installed" == 0 && -e "$stage/previous.saver" ]]; then
            if [[ -e "$destination" || -L "$destination" ]] ||
               ! /bin/mv -- "$stage/previous.saver" "$destination"; then
              printf 'Previous copy preserved at %s\n' "$stage/previous.saver" >&2
              /bin/rmdir -- "$lock"
              return
            fi
          fi
          /bin/rm -rf -- "$stage"
        fi
        /bin/rmdir -- "$lock"
      }
      trap cleanup EXIT
      trap 'exit 130' INT
      trap 'exit 143' TERM

      if [[ -L "$destination" ]]; then
        printf 'Move the existing link before installing: %s\n' "$destination" >&2
        exit 1
      fi
      if [[ -e "$destination" ]]; then
        bundle_id="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$destination/Contents/Info.plist" 2>/dev/null || true)"
        if [[ "$bundle_id" != 'com.mattkapus.tunnelscreensaver' ]]; then
          printf 'A different item already uses this name: %s\n' "$destination" >&2
          exit 1
        fi
      fi

      work="$(/usr/bin/mktemp -d /private/tmp/tunnel-screensaver-build.XXXXXX)"
      /usr/bin/ditto "$source_root" "$work/Source"
      printf 'Building Tunnel Screensaver with Xcode…\n'
      /usr/bin/xcodebuild -quiet -project "$work/Source/Tunnel Screensaver.xcodeproj" \
        -target 'Tunnel Screensaver' -configuration Release ARCHS=arm64 \
        "SYMROOT=$work/Products" "OBJROOT=$work/Intermediates" build

      stage="$(/usr/bin/mktemp -d "$directory/.tunnel-screensaver.XXXXXX")"
      /usr/bin/ditto "$work/Products/Release/Tunnel Screensaver.saver" "$stage/Tunnel Screensaver.saver"
      /usr/bin/codesign --verify --strict "$stage/Tunnel Screensaver.saver"
      if [[ -e "$destination" ]]; then
        /bin/mv -- "$destination" "$stage/previous.saver"
      fi
      /bin/mv -- "$stage/Tunnel Screensaver.saver" "$destination"
      installed=1
      printf 'Installed %s\n' "$destination"
    SHELL
    installer.chmod 0755
  end

  def caveats
    <<~EOS
      Close System Settings, then build and install with:
        tunnel-screensaver-install

      Choose Tunnel Screensaver in System Settings → Wallpaper → Screen Saver → Other.
      The build needs Xcode’s Metal Toolchain. After upgrading the formula,
      run the installer again to update the user copy.
    EOS
  end

  test do
    assert_predicate libexec/"source/Tunnel Screensaver.xcodeproj/project.pbxproj", :file?
    assert_predicate libexec/"source/Shared/Tunnel.metal", :file?
    system "/bin/bash", "-n", bin/"tunnel-screensaver-install"
  end
end
