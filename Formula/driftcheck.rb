class Driftcheck < Formula
  desc "Pre-push hook that detects documentation drift using LLMs"
  homepage "https://github.com/deichrenner/driftcheck"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/deichrenner/driftcheck/releases/download/v#{version}/driftcheck-macos-aarch64"
      sha256 "17a78007fe9c85ce2489d8105b16ceb1f13d08c6f110cde3e4ea6af5e0493a42"

      def install
        bin.install "driftcheck-macos-aarch64" => "driftcheck"
      end
    end
    on_intel do
      url "https://github.com/deichrenner/driftcheck/releases/download/v#{version}/driftcheck-macos-x86_64"
      sha256 "a4170c0f0aa26ce49a2e14aa400b59b9bbe0fe1e2d00c13707d67878c6cc62f7"

      def install
        bin.install "driftcheck-macos-x86_64" => "driftcheck"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deichrenner/driftcheck/releases/download/v#{version}/driftcheck-linux-aarch64"
      sha256 "528fce0f29898c07e8006d2796dafb64ef94e4f3c08f14bf42d3bc429e25e4ba"

      def install
        bin.install "driftcheck-linux-aarch64" => "driftcheck"
      end
    end
    on_intel do
      url "https://github.com/deichrenner/driftcheck/releases/download/v#{version}/driftcheck-linux-x86_64"
      sha256 "ee9fcf0bdc3abbf5a9a2f7e75c436c289f059d81324851b41bd5d57fe105c917"

      def install
        bin.install "driftcheck-linux-x86_64" => "driftcheck"
      end
    end
  end

  depends_on "ripgrep"

  test do
    # Test that the binary runs and shows version
    assert_match "driftcheck", shell_output("#{bin}/driftcheck --help")
  end
end
