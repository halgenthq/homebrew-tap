# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.33"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.33/halgent_0.0.33_darwin_arm64.tar.gz"
      sha256 "a095e925cc3e939d501ccebfe7dd1a08e12a6906194b9f052b2197c2cb1a58a1"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.33/halgent_0.0.33_darwin_amd64.tar.gz"
      sha256 "e0d4765e821e17e674aa3a2fe0256d71354b99e51b5dbcccd12ad300d8afc808"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.33/halgent_0.0.33_linux_arm64.tar.gz"
      sha256 "4772d65dc68dce7b4689f0e86ecc3f58f7430c1d027ee4be1132006c6f949360"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.33/halgent_0.0.33_linux_amd64.tar.gz"
      sha256 "e434828f52715170abb5b6f6b8a2a8c0002948d9e52e916f69a230dc3b3cd9cf"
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
