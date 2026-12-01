class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.3"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.3/wmux_0.1.3_darwin_arm64.tar.gz"
      sha256 "02ee8232e576ea84478aea642707757fa7533e06cf91b411f8514c05ed5821ec"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.3/wmux_0.1.3_darwin_amd64.tar.gz"
      sha256 "1a3493cf34313cf8068ad086d3b0f82dfff0cb219730c3ad17c2797c4e2c830f"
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
