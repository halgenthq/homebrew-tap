# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.27"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.27/halgent_0.0.27_darwin_arm64.tar.gz"
      sha256 "2952774eec42b200a32762002e8e88e42f26541fde9f18573b2813124b1d0620"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.27/halgent_0.0.27_darwin_amd64.tar.gz"
      sha256 "8bbf751b9e98f6f11c3e70ecbbf68ac31a6a62a307bfc3eb227b9f1cb7e13486"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.27/halgent_0.0.27_linux_arm64.tar.gz"
      sha256 "13acc879837596a7045d1d4d29a28e8fa96bd07e942fdc23601d79715cae26de"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.27/halgent_0.0.27_linux_amd64.tar.gz"
      sha256 "0f11e4dcc492b8a4bd086299b10552868cc48a7c7ffabc38f733a9750f83950a"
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
