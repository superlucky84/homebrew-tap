class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.7"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.7/wmux_0.2.7_darwin_arm64.tar.gz"
      sha256 "c5586faa0ea575f2aa81ae4e6b098686497fa8f5b54c90f3ccc2cc2c9a1cf372"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.7/wmux_0.2.7_darwin_amd64.tar.gz"
      sha256 "1e0c98fc3b1e385a88f1ff20674f659e2b35601aae2497971a0db6d9aa230b5c"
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
