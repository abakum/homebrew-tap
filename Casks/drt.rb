cask "drt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  on_macos do
    version "0.1.9"
    on_arm do
      sha256 "176d8b1910491075b016dfa8edbb9bc1b511cd322c1aaef035e54b25e3eeeb39"
    end
    on_intel do
      sha256 "79a9b261d49ed1569b6a240a302ff3b4e775f27d6014804c71e4776a9b32e465"
    end

    postflight_steps do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/drt"],
          must_succeed: false,
          print_stderr: false
    end
  end
  on_linux do
    version "0.1.9"
    sha256 "8deb63ebaa9d732a6bdb61ae47f7976a11444c6d6c97f86a2aab0f4ec91e746c"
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
