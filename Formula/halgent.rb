# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent.rb.
# A formula, never a cask: brew does not quarantine formula downloads, and the binaries are not notarized.
class Halgent < Formula
  include Language::Node::Shebang

  desc "Control layer between AI agents and the tools they use"
  homepage "https://halgent.com"
  version "0.0.47"
  license :cannot_represent

  depends_on "node"

  # Dred runs on Apple Silicon only, where its eval ran: the pinned llama.cpp build and model come with halgent.
  on_macos do
    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.47/halgent_0.0.47_darwin_arm64.tar.gz"
      sha256 "7f77a2ea69e2a9fa98527a0d4832c2ddc3c116b30843e3bb8930684a4257f358"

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
      url "https://dl.halgent.com/halgent/v0.0.47/halgent_0.0.47_darwin_amd64.tar.gz"
      sha256 "5c7029942ae4768b2d6a198aaf68bc2738224c0cc06cfe4ec3e6c092c7b774b8"
    end
  end

  on_linux do
    depends_on "socat"

    on_arm do
      url "https://dl.halgent.com/halgent/v0.0.47/halgent_0.0.47_linux_arm64.tar.gz"
      sha256 "7e5809b0de560fb5ffc0261e14d192e0d0187ce19b76d336212eb6c97064c16a"
    end
    on_intel do
      url "https://dl.halgent.com/halgent/v0.0.47/halgent_0.0.47_linux_amd64.tar.gz"
      sha256 "e558e621bb7343427e8f082714747abcf6b0651a12a777bbd1f4aa6c0a7c213c"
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
