cask "portwatch" do
  version "0.1.3"
  sha256 "84c840504077d30ad7b7a9de5ed62fc269f6d15b602fa0fba42ee6705bb7a15a"

  url "https://github.com/superlucky84/homebrew-tap/releases/download/portwatch-v#{version}/portwatch-#{version}-arm64.zip"
  name "portwatch"
  desc "Menu bar app that lists local dev servers and stops them through their manager"
  homepage "https://github.com/superlucky84/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "portwatch.app"

  uninstall quit: "io.github.superlucky84.portwatch"

  zap trash: "~/Library/Application Support/io.github.superlucky84.portwatch"

  caveats <<~EOS
    portwatch is not notarized by Apple, so macOS blocks the first launch.
    Open System Settings > Privacy & Security and click "Open Anyway".
    You may need to do this again after an upgrade.
  EOS
end
