cask "macfancurve" do
  version "1.0.1"
  sha256 "3678f72f9e1a31988a9ffe50668f7580d541bc59582735741af9609c7b1d5404"

  url "https://github.com/danielokafor095/macfancurve/releases/download/v#{version}/MacFanCurve-#{version}-arm64.dmg"
  name "MacFanCurve"
  desc "Open-source fan curve controller and thermal monitor for Apple Silicon Macs"
  homepage "https://github.com/danielokafor095/macfancurve"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "MacFanCurve.app"

  uninstall launchctl: "org.macfancurve.helper",
            delete:    [
              "/Library/LaunchDaemons/org.macfancurve.helper.plist",
              "/Library/PrivilegedHelperTools/org.macfancurve.helper",
              "/var/run/org.macfancurve.helper.sock",
            ]

  zap trash: "~/Library/Application Support/MacFanCurve"

  caveats <<~EOS
    Prebuilt releases of MacFanCurve are currently ad-hoc signed.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/MacFanCurve.app
    or allow it in System Settings -> Privacy & Security.

    Note: Applying a manual or curve fan profile installs a local background
    helper (org.macfancurve.helper) on first apply; cancelling keeps read-only
    thermal monitoring active.
  EOS
end
