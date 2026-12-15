cask "epr-experiment" do
  version "1.0.0"
  sha256 "41d02e1f081dd41aea781f64b4ea7b9aeb4f5367ced4b1e5813ff2f00c2f479f"

  url "https://github.com/sergiomtzlosa/epr-experiment/releases/download/v#{version}/EPRLab-#{version}-macos.zip"
  name "EPRLab"
  desc "A simulator for continuous-wave electron paramagnetic resonance"
  homepage "https://github.com/sergiomtzlosa/epr-experiment"

  livecheck do
    url "https://github.com/sergiomtzlosa/epr-experiment"
    strategy :github_latest
  end

  depends_on :macos

  app "EPRLab.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/EPRLab.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/EPRLab.app",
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
