cask "tunnel-screensaver" do
  version "1.1.0"
  sha256 "dd5ebc35685b6e2d57952f0fa79b8ea2e24e985aefad3ed34a7b3d6f16c1c00a"

  url "https://github.com/tunnel-screensaver/tunnel-screensaver/releases/download/v#{version}/Tunnel-Screensaver-#{version}-macOS-arm64.zip"
  name "Tunnel Screensaver"
  desc "Procedural wormhole and underground tunnel screensaver"
  homepage "https://github.com/tunnel-screensaver/tunnel-screensaver"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  screen_saver "Tunnel Screensaver.saver"

  caveats <<~EOS
    Select Tunnel Screensaver in System Settings → Wallpaper → Screen Saver → Other.

    This is a locally signed build. If macOS asks for approval, see:
      https://github.com/tunnel-screensaver/tunnel-screensaver#if-macos-asks-for-approval
  EOS
end
