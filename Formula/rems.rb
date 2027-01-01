class Rems < Formula
  desc "Command-line tool for macOS Reminders"
  homepage "https://github.com/ivankovnatsky/rems"
  url "https://github.com/ivankovnatsky/rems.git",
      tag:      "v0.1.1",
      revision: "7d2874a5be7a6b1a388d5a52b8ed2c3d73f20cf7"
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
