cask "drt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  on_macos do
    version "0.1.6"
    on_arm do
      sha256 "33d48d5abca12add18ebd87675c5febe914c79f6200355bfdc46384d525977a0"
    end
    on_intel do
      sha256 "f232255607ad9cdbd7c881c05747d287a2537f2f9b39dab672ed3e27a07f032c"
    end

    postflight_steps do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/drt"],
          must_succeed: false,
          print_stderr: false
    end
  end
  on_linux do
    version "0.1.6"
    sha256 "e9ac57a98c0e8dd8e21b1ac8b2767f8018d0e0f744a5e545b7d7b73c7c253ce5"
    depends_on arch: :x86_64
  end

  url "https://github.com/abakum/drt/releases/download/v#{version}-lw/drt-#{version}-#{os}-#{arch}.tar.gz"
  name "drTags"
  desc "Media tagger for DaVinci Resolve"
  homepage "https://github.com/abakum/drt"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-lw$/i)
    strategy :github_latest
  end

  binary "drt"

  caveats "Optional desktop integration is managed interactively by drt -h. Remove it before upgrading or uninstalling."
end
