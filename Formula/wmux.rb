class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.0"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.0/wmux_0.2.0_darwin_arm64.tar.gz"
      sha256 "27b1e06f3e72fe88847832a591500e24ac5832e5db35b0c96984ee2b1432b2a6"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.0/wmux_0.2.0_darwin_amd64.tar.gz"
      sha256 "1ea45147db2a82e18cdad699ef469c8b30d22ed6021919f9d764c335f440465a"
    end
  end

  def install
    bin.install "wmux"
  end

  def caveats
    <<~EOS
      Start the control daemon (launchd):  brew services start wmux
      Check tmux, the agent CLIs and their logins:  wmux setup
      Add the tmux popup key (prefix + v by default):  wmux keys install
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
