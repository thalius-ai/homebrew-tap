class Hippo < Formula
  desc "Hippocampus in your terminal: search, import and browse your documents"
  homepage "https://www.thalius.ai/developers"
  version "0.1.2"
  license "MIT"

  on_macos do
    url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.2/hippo-0.1.2-macos-universal.tar.gz"
    sha256 "536a20e47df7f71145775384d82b1fecff87531719a8f4bb368c5606e203cd41"
  end

  on_linux do
    on_arm do
      url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.2/hippo-0.1.2-linux-arm64.tar.gz"
      sha256 "91a254d532799bae5eb244ea40348412f87382698eb1dacd5f6a2864e3c38e18"
    end
    on_intel do
      url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.2/hippo-0.1.2-linux-x64.tar.gz"
      sha256 "3a08e3817d741675fbef836af3923a6a6bdfa69f2883e0639d80cb36ae2b8bbe"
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
