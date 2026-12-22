class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.2"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.2/wmux_0.2.2_darwin_arm64.tar.gz"
      sha256 "a14503ceba1db18106e4ce1145b293323e1e3abcddee05e4671c2e2c9f495643"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.2/wmux_0.2.2_darwin_amd64.tar.gz"
      sha256 "acf0b765ab78b0057b3de094cf932b619c5041df9f4e4e89a4e9752957a637f6"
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
