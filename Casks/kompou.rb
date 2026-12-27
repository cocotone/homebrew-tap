cask "kompou" do
  arch arm: "arm64", intel: "x64"

  version "1.4.1"
  sha256 arm:          "69af1a8102250a7f7421d5fd373fb886c867544510e59c030430e5552764e99f",
         intel:        "69af1a8102250a7f7421d5fd373fb886c867544510e59c030430e5552764e99f",
         arm64_linux:  "ed51a0c43094bb39a81b4e1427a5c466b9cc474639683f46fd393a0232259898",
         x86_64_linux: "3067edf46b86e6498cdaa67dba867fbc7c6b766864f6450b6887fe01a0082b2a"

  on_macos do
    url "https://github.com/cocotone/kompou/releases/download/v#{version}/kompou-#{version}-macos-universal.dmg"

    app "kompou-#{version}-macos-universal/kompou-gui.app"
    binary "kompou-#{version}-macos-universal/bin/kompou"
  end
  on_linux do
    url "https://github.com/cocotone/kompou/releases/download/v#{version}/kompou-#{version}-linux-#{arch}.tar.gz"

    binary "kompou-#{version}-linux-#{arch}/bin/kompou"
  end

  name "Kompou"
  desc "Build MSI, PKG and DMG installer packages from TypeScript"
  homepage "https://github.com/cocotone/kompou"

  livecheck do
    url :url
    strategy :github_latest
  end

  caveats <<~EOS
    Examples, docs and other bundled files are in:
      #{staged_path}
  EOS
end
