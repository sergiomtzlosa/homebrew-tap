cask "quantum-kit-educational" do
  version "1.0.0"
  sha256 "337e2419d2cbcb212e67a3b465c84079cf09325d0f1a81b821e1ff8f71cf3210"

  url "https://github.com/sergiomtzlosa/quantum-kit-educational/releases/download/v#{version}/QuantumKitEducational-#{version}-macos.zip"
  name "Quantum Kit Educational"
  desc "An interactive native macOS laboratory for exploring quantum physics"
  homepage "https://github.com/sergiomtzlosa/quantum-kit-educational"

  livecheck do
    url "https://github.com/sergiomtzlosa/quantum-kit-educational"
    strategy :github_latest
  end

  depends_on :macos

  app "QuantumKitEducational.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/QuantumKitEducational.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/QuantumKitEducational.app",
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
