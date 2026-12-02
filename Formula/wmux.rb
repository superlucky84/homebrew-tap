class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.4"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.4/wmux_0.1.4_darwin_arm64.tar.gz"
      sha256 "43c36056d097b083ca5c376691d6ea0332e3efb8d7f68390f173647c3899e547"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.4/wmux_0.1.4_darwin_amd64.tar.gz"
      sha256 "556ba5e484da2546c91bc276f43765b4f5cd50e48e6b6520e0a427485de4cb9c"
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
