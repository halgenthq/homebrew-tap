# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.29"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.29/halgent_0.0.29_darwin_arm64.tar.gz"
      sha256 "448752f5ef2744f56178ab1dbcdb385190b89b880cce51c7cbc148d5028f9663"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.29/halgent_0.0.29_darwin_amd64.tar.gz"
      sha256 "4b8934b1d1cdc648832d2672cb5db8904206d15a167b6b8b8404cbb57a916eab"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.29/halgent_0.0.29_linux_arm64.tar.gz"
      sha256 "daf49661dbecd2536ee00b47d5e29ed85a56838da2bb888f77e57bd14b91f399"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.29/halgent_0.0.29_linux_amd64.tar.gz"
      sha256 "e5157a06c6f8e2ae9c7eccdd83e03fc36abcde86038d46d25dfd39e10d654afd"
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
