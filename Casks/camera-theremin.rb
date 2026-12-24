cask "camera-theremin" do
  version "1.0.0"
  sha256 "26f2b270bcc8ac5e8d67063e20c5ffb126a99231649cb61ad654cefa0df37d07"

  url "https://github.com/sergiomtzlosa/camera-theremin/releases/download/v#{version}/CameraTheremin-#{version}-macos.zip"
  name "Camera Theremin"
  desc "A theremin controlled with macOS built-in camera"
  homepage "https://github.com/sergiomtzlosa/camera-theremin"

  livecheck do
    url "https://github.com/sergiomtzlosa/camera-theremin"
    strategy :github_latest
  end

  depends_on :macos

  app "CameraTheremin.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/CameraTheremin.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/CameraTheremin.app",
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
