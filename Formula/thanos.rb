class Thanos < Formula
  desc "Deletes node_modules and Rust target/ in idle git checkouts (macOS launchd)"
  homepage "https://github.com/anubhavitis/thanos"
  url "https://github.com/anubhavitis/thanos/releases/download/v0.1.1/thanos-v0.1.1-aarch64-apple-darwin.tar.gz"
  version "0.1.1"
  sha256 "0e28bf499f2f6350f50964958a17197e380e3d10ac7f303671141caf8e0e368c"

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
