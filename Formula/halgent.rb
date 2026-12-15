# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.30"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.30/halgent_0.0.30_darwin_arm64.tar.gz"
      sha256 "0c53143972cbba97498a2706e9a7c70f859ca25716b6faf2a5f60fdc1c58f2a3"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.30/halgent_0.0.30_darwin_amd64.tar.gz"
      sha256 "36647b8a475785a53e79acc32a604ca20b5a59b66e0ca955e8bd41861609ffa0"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.30/halgent_0.0.30_linux_arm64.tar.gz"
      sha256 "90d8b158747b80674ad4efeb7f4e3b014701c88906a2895e945b30eab54d55f5"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.30/halgent_0.0.30_linux_amd64.tar.gz"
      sha256 "e99716c24e17d5d1b603aeb9caca7320ae0d2e2c62461f082b80b34bd6c4d158"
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
