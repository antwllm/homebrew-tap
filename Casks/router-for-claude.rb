# Homebrew cask for Router for Claude.
cask "router-for-claude" do
  version "1.1.0"
  sha256 "aeda9de2b4e938cf0cd526e07cac0390ab0bb3a8a0dc875766e1261fc8fc0c3a"

  url "https://github.com/antwllm/claude-router/releases/download/v#{version}/Router-for-Claude-#{version}.dmg"
  name "Router for Claude"
  desc "Run several Claude Desktop instances, one per account"
  homepage "https://github.com/antwllm/claude-router"

  depends_on macos: :ventura

  app "Router for Claude.app"
  binary "#{appdir}/Router for Claude.app/Contents/MacOS/RouterForClaude", target: "router-for-claude"

  uninstall quit:   "io.github.antwllm.routerforclaude",
            script: {
              executable: "#{appdir}/Router for Claude.app/Contents/MacOS/RouterForClaude",
              args:       ["release"],
            }

  zap trash: [
    "~/Library/Application Support/Router for Claude/settings.json",
    "~/Library/Logs/RouterForClaude.log",
  ]
end
