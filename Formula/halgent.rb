# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.32"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.32/halgent_0.0.32_darwin_arm64.tar.gz"
      sha256 "2edb21d6df12889653ba83123f3587f22aad92a0734fde0af8201e696ed99967"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.32/halgent_0.0.32_darwin_amd64.tar.gz"
      sha256 "13c3645cc94ff9aad15f55ed4ecd93297b6dfd6b7fb76eb1730a2519eccb5b2a"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.32/halgent_0.0.32_linux_arm64.tar.gz"
      sha256 "6353eba300d1d9c920e8535357046529d7698ca8c8fa97d5f8ac666b70d1aa56"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.32/halgent_0.0.32_linux_amd64.tar.gz"
      sha256 "aec50475ea82c2758a903afc1e3b3ee41d05f72c39b10f01cef19574141b988a"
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
