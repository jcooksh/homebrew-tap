cask "turbofind" do
  version "0.2.0"
  sha256 :no_check

  url "https://github.com/jcooksh/turbofind/archive/refs/heads/main.tar.gz"
  name "TurboFind"
  desc "Private, fully-local semantic file search for macOS"
  homepage "https://github.com/jcooksh/turbofind"

  depends_on macos: ">= :ventura"
  depends_on formula: "python@3.12"

  # TurboFind is not a prebuilt, self-contained app: the menu-bar shell drives a
  # Python engine (turbovec + local ML models) that lives in ~/turbofind. The
  # bootstrap clones the repo there, builds the venv, installs deps, creates a
  # stable signing identity, builds + signs the app, and launches it.
  installer script: {
    executable: "/bin/bash",
    args:       ["-c",
                 "curl -fsSL https://raw.githubusercontent.com/jcooksh/turbofind/main/menubar/brew-install.sh | bash"],
  }

  uninstall quit: "com.turbofind.menubar"

  zap trash: [
    "~/turbofind",
    "~/.turbofind",
    "~/Library/Preferences/com.turbofind.menubar.plist",
  ]

  caveats <<~EOS
    TurboFind builds from source on install (it needs the local Python engine),
    so the first install runs for a few minutes while it downloads dependencies.

    One-time: System Settings → Privacy & Security → Full Disk Access →
    add ~/turbofind/menubar/TurboFind.app and switch it on, so it can read your
    files without re-prompting. Everything stays on your machine.
  EOS
end
