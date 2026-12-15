# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.31"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.31/halgent_0.0.31_darwin_arm64.tar.gz"
      sha256 "af9e8f020ab9eddd4c651f3457a72aada630799b00cdc2cd6243a9615520d004"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.31/halgent_0.0.31_darwin_amd64.tar.gz"
      sha256 "f29fd676e4e210a2de06a74943848998eebd5c7a7991dc2e430a8aafe6475d3d"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.31/halgent_0.0.31_linux_arm64.tar.gz"
      sha256 "727f5366c1234944679b582f6afde6692c7bf7bac99830b546c7ee9fe7391b3e"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.31/halgent_0.0.31_linux_amd64.tar.gz"
      sha256 "09100daf44a5aab7b4e77c3cf9e7a47db17a2915c3185be9ee63deca47137cd8"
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
