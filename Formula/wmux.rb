class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.3"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.3/wmux_0.2.3_darwin_arm64.tar.gz"
      sha256 "217029bafe4b073132fbe7ddd9f394f3fe29ed3c2529daaff19ca502db6225a8"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.3/wmux_0.2.3_darwin_amd64.tar.gz"
      sha256 "5712705df4c8b3cb5403a04d2085fea310f0c2272bf4281eb9674cb4937b6ce0"
    end
  end

  def install
    bin.install "wmux"
    # Posts macOS notifications as wmux; the daemon finds it at ../libexec next to bin/wmux.
    libexec.install "wmux-notifier.app" if File.directory?("wmux-notifier.app")
  end

  def caveats
    <<~EOS
      Start the control daemon (launchd):  brew services start wmux
      Check tmux, the agent CLIs and their logins:  wmux setup
      Add the tmux popup key (prefix + v by default):  wmux keys install
      Allow wmux's macOS notifications once:  wmux notify on macos && wmux notify test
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
