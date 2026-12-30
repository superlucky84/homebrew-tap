class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.16"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.16/wmux_0.2.16_darwin_arm64.tar.gz"
      sha256 "3e7baf7018e9010ca5ec803de8224490a32d31bfb7a93f918dbe4eb4a22b1d17"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.16/wmux_0.2.16_darwin_amd64.tar.gz"
      sha256 "e4a0f1eb0598b9fb556c0e4c7a82ea6084b437e7646efe075f9e49b41191852b"
    end
  end

  def install
    bin.install "wmux"
    libexec.install "wmux-duo"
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
