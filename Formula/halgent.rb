# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  include Language::Node::Shebang

  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.41"
  license :cannot_represent

  depends_on "node"

  # Dred runs on Apple Silicon only, where its eval ran: the pinned llama.cpp build and model come with halgent.
  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.41/halgent_0.0.41_darwin_arm64.tar.gz"
      sha256 "ba41675fcf32289a9ab452a4fd5fb79f76f251d24bc444cb7b976b0c018ebe60"

      resource "llama" do
        url "https://github.com/ggml-org/llama.cpp/releases/download/b12977/llama-b12977-bin-macos-arm64.tar.gz"
        sha256 "3eca6041c3a4e1a42c56136c34b88c55f5dc52028b8947f3e688548de1d7b1c9"
      end

      # A resource, not a dependency formula: Homebrew trusts only the formula a person names, never its dependencies.
      # The fixed version keeps brew's cached 3 GB download across halgent upgrades.
      resource "dred-model" do
        url "https://huggingface.co/ggml-org/Qwen3.5-4B-GGUF/resolve/8d43d974efc48399cb58957ad49c8b26bf5a109c/Qwen3.5-4B-Q4_K_M.gguf"
        version "1"
        sha256 "217002fa8008ef4fc6d548353a3aebef055a96e6ff8e0e2c0953ef8254a89c14"
      end
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.41/halgent_0.0.41_darwin_amd64.tar.gz"
      sha256 "4008944d165fb27311c9ed519b7e543e9a4fbafacb278f44a607f1354303a31f"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.41/halgent_0.0.41_linux_arm64.tar.gz"
      sha256 "637afae5217a0862187fc7d4e7fe636c8a13eee3dfea7c67f4353bdbbb6977b1"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.41/halgent_0.0.41_linux_amd64.tar.gz"
      sha256 "c8a16ce02aa4c253d4f78c8771f48c69843154fb92f4933725824d1829f7ec53"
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
      resource("dred-model").stage { (libexec/"models").install "Qwen3.5-4B-Q4_K_M.gguf" }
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
