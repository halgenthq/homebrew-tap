# Rendered by scripts/release.sh into halgenthq/homebrew-tap Formula/halgent-dred-model.rb.
# The model Dred judges calls with, pinned by its checksum.
# Its own formula, so a halgent upgrade does not copy it again.
class HalgentDredModel < Formula
  desc "Local model for Halgent's Dred rules"
  homepage "https://halgent.com"
  url "https://huggingface.co/ggml-org/Qwen3.5-4B-GGUF/resolve/8d43d974efc48399cb58957ad49c8b26bf5a109c/Qwen3.5-4B-Q4_K_M.gguf"
  version "1"
  sha256 "217002fa8008ef4fc6d548353a3aebef055a96e6ff8e0e2c0953ef8254a89c14"

  depends_on arch: :arm64
  depends_on :macos

  def install
    pkgshare.install "Qwen3.5-4B-Q4_K_M.gguf"
  end

  test do
    assert_path_exists pkgshare/"Qwen3.5-4B-Q4_K_M.gguf"
  end
end
