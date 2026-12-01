class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.2"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.2/wmux_0.1.2_darwin_arm64.tar.gz"
      sha256 "20c7a55cf45eeda55038a801033801377aef0fbc24965a228a61b5cc2cfa4830"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.2/wmux_0.1.2_darwin_amd64.tar.gz"
      sha256 "d2d1a470a037601e406e0325638e393499f39a8f47a926896b12d2520645557d"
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
