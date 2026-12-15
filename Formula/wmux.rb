class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.9"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.9/wmux_0.1.9_darwin_arm64.tar.gz"
      sha256 "92cfbb3843002086e2f4867fc5ff0964612c581dc7fed8d0174809be7f057436"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.9/wmux_0.1.9_darwin_amd64.tar.gz"
      sha256 "beaea2b04cca6a9378dc3b0790190cc0ad5db2f5dd714448dfc6ca7fbb5b999b"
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
