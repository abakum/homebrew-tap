cask "drt" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux"

  on_macos do
    version "0.1.8"
    on_arm do
      sha256 "c155fa2b20db8b76b5e4562855818367424c7a4909b051a7171cca5ae01f21bb"
    end
    on_intel do
      sha256 "d77e4d245937576b0bcbc289f821f12ab1c95053e40adeffa169377b8528a19f"
    end

    postflight_steps do
      run "/usr/bin/xattr",
          args:         ["-d", "com.apple.quarantine", "{{staged_path}}/drt"],
          must_succeed: false,
          print_stderr: false
    end
  end
  on_linux do
    version "0.1.8"
    sha256 "433c1f847f9ae21f8963debedb2a7e738f160d730588738547aa734f3261bf66"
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
