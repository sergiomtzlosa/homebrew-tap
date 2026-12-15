cask "edge-physics" do
  version "1.0.0"
  sha256 "43de8ed8778425931e549ae67575f0934b304143a36f76c7dffe478cdc66997c"

  url "https://github.com/sergiomtzlosa/edge-physics/releases/download/v#{version}/EdgePhysics-#{version}-macos.zip"
  name "Edge Physics"
  desc "Five interactive quantum experiments"
  homepage "https://github.com/sergiomtzlosa/edge-physics"

  livecheck do
    url "https://github.com/sergiomtzlosa/edge-physics"
    strategy :github_latest
  end

  depends_on :macos

  app "EdgePhysics.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/EdgePhysics.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/EdgePhysics.app",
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
