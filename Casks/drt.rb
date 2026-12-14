cask "drt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  on_macos do
    version "0.1.5"
    on_arm do
      sha256 "52f6da3bf43f496bedbd02d741e0f48fb85341f0f5c6ab8848f01256d63c464e"
    end
    on_intel do
      sha256 "71c9ab60a2042e21981412f8bb6dfd6681181b64e77b6679aad130b99244d6e3"
    end

    postflight_steps do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/drt"],
          must_succeed: false,
          print_stderr: false
    end
  end
  on_linux do
    version "0.1.5"
    sha256 "5c6b21b8a0ee0e8102956fc1930a75c337c13295a2abbbd2d7da28b9695839d3"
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
