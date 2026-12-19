cask "pong-pop-finger" do
  version "1.0.0"
  sha256 "1bcdb65e6afc9aa6a987fa40ae88cbd7d5186ab88b8740c69c16391185f6cd4e"

  url "https://github.com/sergiomtzlosa/pong-pop-finger/releases/download/v#{version}/PongPop-#{version}-macos.zip"
  name "Pong Pop"
  desc "A neon-arcade Pong game"
  homepage "https://github.com/sergiomtzlosa/pong-pop-finger"

  livecheck do
    url "https://github.com/sergiomtzlosa/pong-pop-finger"
    strategy :github_latest
  end

  depends_on :macos

  app "PongPop.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/PongPop.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/PongPop.app",
        ]
  end

  caveats <<~EOS
    This app is not notarized and may have a missing or invalid
    signature. Its quarantine attribute is removed and the app is
    ad-hoc signed automatically during installation, bypassing
    Gatekeeper's first-launch check for this app.

    Rewriting an invalid signature can mask tampering. Only install
    releases you trust and whose checksum you verified.

    Do not disable SIP or Gatekeeper globally.
  EOS
end
