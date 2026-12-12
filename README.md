# antwllm/tap

Homebrew tap for [Router for Claude](https://github.com/antwllm/claude-router) : run several Claude Desktop
instances, one per account, and send sign-ins and `claude://` links to the right one.

```bash
brew tap antwllm/tap
brew trust --tap antwllm/tap      # Homebrew asks to trust a tap before installing from it
brew install --cask router-for-claude
```

Update with `brew upgrade --cask router-for-claude`, remove with `brew uninstall --cask router-for-claude`.

Router for Claude is not affiliated with Anthropic. Claude is a trademark of Anthropic, PBC.
