class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.11"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.11/wmux_0.1.11_darwin_arm64.tar.gz"
      sha256 "3df1ca7203a7fa2c1dc0117603ae90e0a1616478c4eac19868451903ec21e7e5"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.11/wmux_0.1.11_darwin_amd64.tar.gz"
      sha256 "dbc8fbade38d37dc81f938094b2605727bda3a8964216e5e868f0616daf9344d"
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
