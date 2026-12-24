class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.13"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.13/wmux_0.2.13_darwin_arm64.tar.gz"
      sha256 "8209a99d4f38064deff5fcbcd06c1560ce5d66aea2725fdd9ffb525a93769ba4"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.13/wmux_0.2.13_darwin_amd64.tar.gz"
      sha256 "a9f15897553b38007193e6804df6a23f905875773bd1aaef398d05ee19306a6d"
    end
  end

  def install
    bin.install "wmux"
    # Posts macOS notifications as wmux; the daemon finds it at ../libexec next to bin/wmux.
    libexec.install "wmux-notifier.app" if File.directory?("wmux-notifier.app")
  end

  def post_install
    # The notifier also registers itself before sending if no GUI session is available here.
    notifier = libexec/"wmux-notifier.app/Contents/MacOS/wmux-notifier"
    quiet_system notifier.to_s, "--register" if notifier.executable?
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
