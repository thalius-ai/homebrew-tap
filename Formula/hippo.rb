class Hippo < Formula
  desc "Hippocampus in your terminal: search, import and browse your documents"
  homepage "https://www.thalius.ai/developers"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.0/hippo-0.1.0-macos-universal.tar.gz"
    sha256 "033b12dab0cca25e2d16922f1a75ef05eb1c8ff4e856fa1c37f9339e57ebbcaf"
  end

  on_linux do
    on_arm do
      url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.0/hippo-0.1.0-linux-arm64.tar.gz"
      sha256 "61e742cb88a2ef8626fe4f632d690d7e6e3a620695257bb5e4823cf0e865c865"
    end
    on_intel do
      url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.0/hippo-0.1.0-linux-x64.tar.gz"
      sha256 "9a6ca7ff357a847db174d315c87f778defe6ca94484b4e72eba594ce01f9c728"
    end
  end

  def install
    bin.install "hippo"
    bash_completion.install "completions/hippo.bash" => "hippo"
    zsh_completion.install "completions/_hippo"
    fish_completion.install "completions/hippo.fish"
    man1.install Dir["man/*.1"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hippo --version")
  end
end
