cask "bonding-machine" do
  version "1.0.0"
  sha256 "c02ac964248b3f8c171050bb4e4d6d89670fdf986627c075c88411b0aa91d135"

  url "https://github.com/sergiomtzlosa/bonding-machine/releases/download/v#{version}/BondingMachine-#{version}-macos.zip"
  name "Bonding Machine"
  desc "A fictional benchtop ultrasonic wedge bonder"
  homepage "https://github.com/sergiomtzlosa/bonding-machine"

  livecheck do
    url "https://github.com/sergiomtzlosa/bonding-machine"
    strategy :github_latest
  end

  depends_on :macos

  app "BondingMachine.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/BondingMachine.app"],
        must_succeed: false

    run "/bin/sh",
        args: [
          "-c",
          'codesign --verify --deep --strict "$1" 2>/dev/null || ' \
          '{ codesign --force --deep --sign - "$1" && ' \
          'codesign --verify --deep --strict "$1"; }',
          "sh",
          "{{appdir}}/BondingMachine.app",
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
