class Hippo < Formula
  desc "Hippocampus in your terminal: search, import and browse your documents"
  homepage "https://www.thalius.ai/developers"
  version "0.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.1/hippo-0.1.1-macos-universal.tar.gz"
    sha256 "c373dd773c6198b9fcd119bb774c47fb5ee5bb6024f517641970c594bfd08928"
  end

  on_linux do
    on_arm do
      url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.1/hippo-0.1.1-linux-arm64.tar.gz"
      sha256 "db0a6b8d4973d5130f2300ee67868f6769d34ffea8d8c3ddc9192301a5b50a46"
    end
    on_intel do
      url "https://github.com/thalius-ai/hippo-cli/releases/download/v0.1.1/hippo-0.1.1-linux-x64.tar.gz"
      sha256 "6ec5d61a4ba924943794d97eae67f05a8694a438be1d0dd22d4d2afd5cee401e"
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
