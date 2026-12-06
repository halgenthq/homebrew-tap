# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.26"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.26/halgent_0.0.26_darwin_arm64.tar.gz"
      sha256 "d1cc0dc67b7679582a6cd0e843206f785ab5346d6310bc1ae2ae7d4a07a9d3a8"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.26/halgent_0.0.26_darwin_amd64.tar.gz"
      sha256 "03829baf72a3b6e12cb05af60a633c9be953a547b7a20bfb9025962b8231ec22"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.26/halgent_0.0.26_linux_arm64.tar.gz"
      sha256 "532a07b89b2e8405d356b836ba2faba6a0d172c174dcedd459b1a3e9ad04181b"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.26/halgent_0.0.26_linux_amd64.tar.gz"
      sha256 "eee7553fd75c3ca64b2f342fffd7abc9c8c48a83759c5d71e044afb41df4add1"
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
