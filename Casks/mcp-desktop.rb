cask "mcp-desktop" do
  version "0.1.0"

  on_intel do
    url "https://github.com/vinkius-labs/mcp-desktop/releases/download/v#{version}/Vinkius.Desktop_#{version}_x64.dmg"
    sha256 "3d07076bdc23b2074ce8aad171bbeb90d9071be5aacd0813c01469cb9a26f12e"
  end

  on_arm do
    url "https://github.com/vinkius-labs/mcp-desktop/releases/download/v#{version}/Vinkius.Desktop_#{version}_aarch64.dmg"
    sha256 "ca3b672c865a040e88ec0a55e489d05d31d76f788066e4beba563fe090e9d6e2"
  end

  name "MCP Desktop"
  desc "Discover, install, and manage MCP servers for AI agents"
  homepage "https://vinkius.com"

  depends_on macos: ">= :catalina"

  app "Vinkius Desktop.app"

  zap trash: [
    "~/Library/Application Support/com.vinkius.desktop",
    "~/Library/Caches/com.vinkius.desktop",
    "~/Library/Preferences/com.vinkius.desktop.plist",
    "~/Library/Saved Application State/com.vinkius.desktop.savedState",
  ]
end
