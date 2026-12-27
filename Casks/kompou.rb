cask "kompou" do
  arch arm: "arm64", intel: "x64"

  version "1.4.3"
  sha256 arm:          "0123c5b00146539dca5ecc1f2c3a6389f60f594b09e180140bfb020b4ef97870",
         intel:        "0123c5b00146539dca5ecc1f2c3a6389f60f594b09e180140bfb020b4ef97870",
         arm64_linux:  "a595e4bdee8b7fdb203f8fd7271e5e1d6031b697579cd70531368d7b48167e9c",
         x86_64_linux: "22a70709f5239b82fce7b94c3e21895d9c08bfb473316a35b7dd35c3919c5f65"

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
