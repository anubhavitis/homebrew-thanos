class Thanos < Formula
  desc "Deletes node_modules and Rust target/ in idle git checkouts (macOS launchd)"
  homepage "https://github.com/anubhavitis/thanos"
  url "https://github.com/anubhavitis/thanos/releases/download/v0.1.0/thanos-v0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "a3513b7064ef50ce5c55f96cc477cabab0d14f5ed42a0e3fa2d86ba9a1bdefc2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "thanos"
  end

  def caveats
    <<~EOS
      Watch something, then enable the daily jobs:
        thanos add repo <path> [at HH:MM]
        thanos setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/thanos --version")
  end
end
