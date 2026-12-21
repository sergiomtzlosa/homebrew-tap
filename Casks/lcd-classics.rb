cask "lcd-classics" do
  version "1.0.0"
  sha256 "046134629717e9e2f38bb2706ac3208f1401c1725f65011ed4f811d3a3c3595e"

  url "https://github.com/sergiomtzlosa/lcd-classics/releases/download/v#{version}/LCD.Classics-#{version}-macos.zip"
  name "LCD Classics"
  desc "LCD Classics is a native macOS game collection with ten original handheld LCD games"
  homepage "https://github.com/sergiomtzlosa/lcd-classics"

  livecheck do
    url "https://github.com/sergiomtzlosa/lcd-classics"
    strategy :github_latest
  end

  depends_on :macos

  app "LCD Classics.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/LCD Classics.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/LCD Classics.app",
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
