# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.28"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.28/halgent_0.0.28_darwin_arm64.tar.gz"
      sha256 "8f163fe748a6b653313444e072654e50f346fa14444ca8cd6af28a57bb2c1082"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.28/halgent_0.0.28_darwin_amd64.tar.gz"
      sha256 "a4cd0b001847bc100a9c2dd360528c92175a51b1d2e3e027cb93e62399d35c80"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.28/halgent_0.0.28_linux_arm64.tar.gz"
      sha256 "fc54f573ff75c26472df3bbb00288453ddebcf32ae34f9b79ecf865a8aaca5a0"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.28/halgent_0.0.28_linux_amd64.tar.gz"
      sha256 "5370f2a41d58e6fd85b33fb8d5668047b180810c8d9a6147d0af07547744a483"
    end
  end

  def install
    bin.install "halgent"
  end

  def caveats
    s = <<~EOS
      halgent run -- claude needs sandbox-runtime (srt) 0.0.79, which brew cannot install:
        npm install -g --ignore-scripts @anthropic-ai/sandbox-runtime@0.0.79
    EOS
    on_linux do
      s += <<~EOS
        It also needs bubblewrap from your system packages, whose AppArmor profile Ubuntu requires:
          sudo apt-get install bubblewrap
      EOS
    end
    s + "Check the machine with: halgent doctor\n"
  end

  test do
    assert_match "halgent #{version}", shell_output("#{bin}/halgent version")
  end
end
