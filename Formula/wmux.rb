class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.1.5"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.5/wmux_0.1.5_darwin_arm64.tar.gz"
      sha256 "21511be32300cb7ef389c55b79bd56d019a39d3282fbeda4f3174db536d5191d"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.1.5/wmux_0.1.5_darwin_amd64.tar.gz"
      sha256 "e5d8c31bf79de7aa4e7e258434b21793482cd2b0f276ad2e44758984d9a4d2a6"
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
