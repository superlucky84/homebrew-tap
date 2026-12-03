class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.7"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.7/wmux_0.1.7_darwin_arm64.tar.gz"
      sha256 "d539853fa13db2cec7c8f55b063ddecddcc6779312965870da97768b23d90b66"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.7/wmux_0.1.7_darwin_amd64.tar.gz"
      sha256 "76f2402033dc5039f2511c99962ab143e1caca87355fbac705d250e51ab14257"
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
