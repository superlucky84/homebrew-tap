class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.10"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.10/wmux_0.1.10_darwin_arm64.tar.gz"
      sha256 "5d9d682287fa1e547244943c1f97b982fb5c317a76c00b0aa59592cdfa14bfe4"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.10/wmux_0.1.10_darwin_amd64.tar.gz"
      sha256 "7f66f0d7450a20bf2357f9097de3aea96bc57a67f8b2aee73a15692eefc21599"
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
