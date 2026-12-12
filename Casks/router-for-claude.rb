# Homebrew cask for Router for Claude.
cask "router-for-claude" do
  version "1.0.0"
  sha256 "1b52ad5068aed40e3ee23f097faa94bc525f2f11021189908890a947073fed75"

  url "https://github.com/antwllm/claude-router/releases/download/v#{version}/Router-for-Claude-#{version}.dmg"
  name "Router for Claude"
  desc "Run several Claude Desktop instances and send sign-ins and claude:// links to the right one"
  homepage "https://github.com/antwllm/claude-router"

  depends_on macos: ">= :ventura"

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
