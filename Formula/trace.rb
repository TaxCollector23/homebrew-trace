# Trace Homebrew formula.
#
# Installs the `trc` binary from GitHub Releases.
# Homebrew only evaluates the block for the current platform, so each platform's
# sha256 is independent.
class Trace < Formula
  desc "The trust layer for autonomous software engineering"
  homepage "https://github.com/TaxCollector23/trace"
  version "1.3.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TaxCollector23/trace/releases/download/v1.3.4/trace-macos-arm64"
      sha256 "12f68411c599bf7717a942f7c5b68b3b10eb122af25a35aaed5730bdd3a22079"
    end
    on_intel do
      url "https://github.com/TaxCollector23/trace/releases/download/v1.3.4/trace-macos-x64"
      sha256 "780be79fbcb1b4d1d1bc3d952c299f490d894382d36c072026fb32a75b8df3b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TaxCollector23/trace/releases/download/v1.3.4/trace-linux-arm64"
      sha256 "73ee2d8fc20af0f24ea058b690a4442b8c404b3d3f16e23873d170fc2d62f2a1"
    end
    on_intel do
      url "https://github.com/TaxCollector23/trace/releases/download/v1.3.4/trace-linux-x64"
      sha256 "c34f84f67d33f5e42e95c8df0e831a28897c0623736767b82dea1b1da05f14ea"
    end
  end

  def install
    # The downloaded artifact is the bare binary; install it as `trc`.
    binary = Dir["*"].first
    bin.install binary => "trc"
  end

  def caveats
    <<~EOS
      Start the local dashboard with:
        trc dashboard
    EOS
  end

  test do
    assert_match "Trace 1.3.4", shell_output("#{bin}/trc --version")
  end
end
