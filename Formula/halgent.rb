# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.34"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.34/halgent_0.0.34_darwin_arm64.tar.gz"
      sha256 "1fa80d88c2c6a1933bfd7573e79be302af38f4d0bfc1f33a226178999e2329bd"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.34/halgent_0.0.34_darwin_amd64.tar.gz"
      sha256 "861f98826368c0c678370da7a89e52bfe72cd293dbcbf910398c78811e4e753b"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.34/halgent_0.0.34_linux_arm64.tar.gz"
      sha256 "52679aeea4fcb73b922733e00566ec849c8f41ef26fab0d678761ca690e3fb95"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.34/halgent_0.0.34_linux_amd64.tar.gz"
      sha256 "47b19bcb8d809833558f8de6938ed686081bb2e9c2e0f0f39d3ca2651ba71a36"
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
