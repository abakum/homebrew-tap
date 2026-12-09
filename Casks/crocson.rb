# typed: false
# frozen_string_literal: true

cask "crocson" do
  arch arm: "arm64", intel: "amd64"

  version "1.11.77"
  on_macos do
    sha256 arm:   "41691d126c97d543cccbb2f9313e3aff2a8fa6e5c182d5e779a9c34ddefb8693",
           intel: "46285a91610fa88f68a3a76968949a7da43e139d7d6c00694b04ea0336c01541"

    url "https://github.com/abakum/crocson/releases/download/v#{version}/crocson-#{arch}.dmg"
  end
  on_linux do
    sha256 "f6d339b540f2ce0e2fde9404d0f6e9d942875eff73bb6e4021badb4c097ed0aa" # linux-amd64

    url "https://github.com/abakum/crocson/releases/download/v#{version}/crocson.tar.xz"
    depends_on arch: :x86_64
  end

  name "crocson"
  desc "GUI for croc — secure file transfer tool"
  homepage "https://github.com/abakum/crocson"

  livecheck do
    url :url
    strategy :github_latest
  end

  on_macos do
    app "crocson.app"

    postflight do
      system_command "/usr/bin/xattr",
                     args: ["-r", "-d", "com.apple.quarantine", staged_path/"crocson.app"]
    end

    zap trash: "~/Library/Preferences/fyne/com.github.abakum.crocson/preferences.json"
  end

  on_linux do
    data_home = Pathname(ENV.fetch("XDG_DATA_HOME", ""))
    data_home = Pathname(Dir.home)/".local/share" unless data_home.absolute?

    artifact "crocson/usr/local/bin/crocson", target: "#{HOMEBREW_PREFIX}/bin/crocson"
    artifact "crocson/usr/local/share/applications/com.github.abakum.crocson.desktop",
             target: "#{data_home}/applications/com.github.abakum.crocson.desktop"
    artifact "crocson/usr/local/share/pixmaps/com.github.abakum.crocson.png",
             target: "#{data_home}/icons/hicolor/512x512/apps/com.github.abakum.crocson.png"

    preflight_steps do
      inreplace "crocson/usr/local/share/applications/com.github.abakum.crocson.desktop",
                "Exec=crocson\n", "Exec=\"{{HOMEBREW_PREFIX}}/bin/crocson\"\n"
    end
  end
end
