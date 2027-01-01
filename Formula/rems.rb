class Rems < Formula
  desc "Command-line tool for macOS Reminders"
  homepage "https://github.com/ivankovnatsky/rems"
  url "https://github.com/ivankovnatsky/rems.git",
      tag:      "v0.1.0",
      revision: "a5e673e6b6503c37025e2c9cb0c3ad8a6c985b46"
  license "MIT"

  depends_on :macos

  deny_network_access!

  def fetch
    system "swift", "package", "resolve", "--disable-sandbox"
  end

  def install
    system "swift", "build", *std_swift_args
    bin.install ".build/release/rems"
  end

  test do
    assert_match "USAGE: rems", shell_output("#{bin}/rems --help")
  end
end
