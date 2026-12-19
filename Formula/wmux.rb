class Wmux < Formula
  desc "Control tower for AI agent CLI sessions in tmux"
  homepage "https://github.com/superlucky84/wmux"
  version "0.2.1"
  license "MIT"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.1/wmux_0.2.1_darwin_arm64.tar.gz"
      sha256 "979914e486f09c3c5976d24dd5a27be9d1033ced97218b3718ba729e599a037d"
    end
    on_intel do
      url "https://github.com/superlucky84/wmux/releases/download/v0.2.1/wmux_0.2.1_darwin_amd64.tar.gz"
      sha256 "c1cdb0415a9501757f60f99e96ad038610490fcdbdc44277cd055911240f5965"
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
