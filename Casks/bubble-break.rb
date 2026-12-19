cask "bubble-break" do
  version "1.0.0"
  sha256 "99411047fb3606af1537dcfa07e0dcb42720c3736b649eb84bd662db6f3e28a3"

  url "https://github.com/sergiomtzlosa/bubble-break/releases/download/v#{version}/BubbleBreak-#{version}-macos.zip"
  name "Bubble Break"
  desc "Bubble Break is a Pang-style 2D arcade game"
  homepage "https://github.com/sergiomtzlosa/bubble-break"

  livecheck do
    url "https://github.com/sergiomtzlosa/bubble-break"
    strategy :github_latest
  end

  depends_on :macos

  app "BubbleBreak.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/BubbleBreak.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/BubbleBreak.app",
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
