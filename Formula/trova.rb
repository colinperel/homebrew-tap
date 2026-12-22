class Trova < Formula
  desc "Search Prowlarr and select releases from the terminal"
  homepage "https://github.com/colinperel/trova"
  url "https://github.com/colinperel/trova/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "7a1e9f9405df815ed6c3a6e868f41b07eaca9e1c887b75cf8c86ce31014c2de5"
  license "GPL-3.0-or-later"

  depends_on "rust" => :build
  depends_on "readline"

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    ENV["TROVA_READLINE_PREFIX"] = formula_opt_prefix("readline")
    system "cargo", "install", *std_cargo_args
  end

  test do
    ENV["XDG_CONFIG_HOME"] = testpath/".config"
    ENV.delete("PROWLARR_API_KEY")
    ENV.delete("PROWLARR_CONFIG_XML")

    assert_equal "trova #{version}", shell_output("#{bin}/trova --version").strip
    system bin/"trova", "--init-config"
    config = testpath/".config/trova/config.toml"
    assert_path_exists config
    assert_equal 0600, config.stat.mode & 0777
  end
end
