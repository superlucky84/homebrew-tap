class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.1"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.1/wmux_0.1.1_darwin_arm64.tar.gz"
      sha256 "02007fda9b88fd1dfa8ae8f9775d07794b9f4a37437e335483fd095f19c389e0"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.1/wmux_0.1.1_darwin_amd64.tar.gz"
      sha256 "4c09095b7e99f3d991785f5122a5a9c95305a17d8c47dca6ab04524a0bd8d7a0"
    end
  end

  def install
    bin.install "wmux"
  end

  def caveats
    <<~EOS
      Start the control daemon (launchd):  brew services start wmux
      Check tmux, the agent CLIs and their logins:  wmux setup
      Add the tmux popup key (prefix + F12 by default):  wmux keys install
      wmux never edits your tmux or agent CLI configuration files.
    EOS
  end

  service do
    run [opt_bin/"wmux", "daemon", "run"]
    environment_variables PATH: std_service_path_env
    keep_alive true
    log_path var/"log/wmux.log"
    error_log_path var/"log/wmux.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wmux version --short")
  end
end
