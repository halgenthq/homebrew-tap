# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  include Language::Node::Shebang

  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.35"
  license :cannot_represent

  depends_on "node"

  # Dred runs on Apple Silicon only, where its eval ran: the pinned llama.cpp build and model come with halgent.
  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.35/halgent_0.0.35_darwin_arm64.tar.gz"
      sha256 "2fcc29f6c00feabd40b57f295fd7df5015e5de83f1ec3eb4abc39f52bbca448a"

      depends_on "halgenthq/tap/halgent-dred-model"

      resource "llama" do
        url "https://github.com/ggml-org/llama.cpp/releases/download/b12977/llama-b12977-bin-macos-arm64.tar.gz"
        sha256 "3eca6041c3a4e1a42c56136c34b88c55f5dc52028b8947f3e688548de1d7b1c9"
      end
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.35/halgent_0.0.35_darwin_amd64.tar.gz"
      sha256 "d1c2c26fbabc54eb59d1c2959483267baa92b056a2f829513c82d525e3bff5d4"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.35/halgent_0.0.35_linux_arm64.tar.gz"
      sha256 "6d2894ae75ce9aa6487164f07f076684b3245ffc8495e477b8fb68f56e8543cf"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.35/halgent_0.0.35_linux_amd64.tar.gz"
      sha256 "f4dffff45001fd812e27096e13b7c5684e20cf9a9389d66ad8d0a0ac826eca08"
    end
  end

  resource "srt" do
    url "https://registry.npmjs.org/@anthropic-ai/sandbox-runtime/-/sandbox-runtime-0.0.79.tgz"
    sha256 "5a730e4367c264ccc4b592af01dab038a6c39db7c184efbd132841688fa854f1"
  end

  def install
    bin.install "halgent"
    # srt stays off PATH, where an srt from npm may already be: halgent looks for it in libexec first.
    resource("srt").stage do
      system "npm", "install", *std_npm_args(prefix: libexec/"srt")
    end
    rewrite_shebang detected_node_shebang, (libexec/"srt/bin/srt").realpath
    if OS.mac? && Hardware::CPU.arm?
      resource("llama").stage { (libexec/"llama").install Dir["*"] }
    end
  end

  def caveats
    s = ""
    on_linux do
      s += <<~EOS
        halgent run -- claude also needs bubblewrap from your system packages, whose AppArmor profile Ubuntu requires:
          sudo apt-get install bubblewrap
      EOS
    end
    s + "Check the machine with: halgent doctor\n"
  end

  test do
    assert_match "halgent #{version}", shell_output("#{bin}/halgent version")
    assert_match "0.0.79", shell_output("#{libexec}/srt/bin/srt --version")
  end
end
