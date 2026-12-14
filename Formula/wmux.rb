class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.8"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.8/wmux_0.1.8_darwin_arm64.tar.gz"
      sha256 "bc330004e91c4c98107765c89aee63694caad1110df4e4484d24ef25cac187a2"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.8/wmux_0.1.8_darwin_amd64.tar.gz"
      sha256 "fd9a4a475ab9d8a91c17195889b935c9c76ba4fb48e15a14951fb021b8b25f38"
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
