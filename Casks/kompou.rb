cask "kompou" do
  arch arm: "arm64", intel: "x64"

  version "1.4.2"
  sha256 arm:          "0ede589fa5462b7d1b507b38dc344af02e2afe5ccaad9a00ae1ff18e79df9e2c",
         intel:        "0ede589fa5462b7d1b507b38dc344af02e2afe5ccaad9a00ae1ff18e79df9e2c",
         arm64_linux:  "3bed18331530acac4a69eb8f1ad51ee9588cfd492509cfa3817e27ad0395bb37",
         x86_64_linux: "76863e2158c086c8d4d25cffc8737aadd1184e922831c7bfdd6fd50effa3f102"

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
