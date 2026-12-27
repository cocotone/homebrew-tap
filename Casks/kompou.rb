cask "kompou" do
  arch arm: "arm64", intel: "x64"

  version "1.4.0"

  on_macos do
    sha256 "b82874517e05f2cb00de0ff3fa0c1b9e5bb30838401087ecbca748b156e44ebf"

    url "https://github.com/cocotone/kompou/releases/download/v#{version}/kompou-#{version}-macos-universal.dmg"

    app "kompou-#{version}-macos-universal/kompou-gui.app"
    binary "kompou-#{version}-macos-universal/bin/kompou"
  end

  on_linux do
    sha256 arm64_linux:  "57eee70c197befe6cac273876a12a55232d1a17a19121964fb0044fd0b831c0e",
           x86_64_linux: "f49db3184e87667612b97a90ddacb76249036b32cb8d3448a8bd628625acde35"

    url "https://github.com/cocotone/kompou/releases/download/v#{version}/kompou-#{version}-linux-#{arch}.tar.gz"

    binary "kompou-#{version}-linux-#{arch}/bin/kompou"
  end

  name "Kompou"
  desc "Build Windows Installer and macOS installer packages from TypeScript"
  homepage "https://github.com/cocotone/kompou"

  livecheck do
    url :url
    strategy :github_latest
  end
end
