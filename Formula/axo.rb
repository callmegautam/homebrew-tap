class Axo < Formula
  desc "Small tools for the terminal"
  homepage "https://github.com/callmegautam/axo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/callmegautam/axo/releases/download/v1.0.0/axo_darwin_arm64.tar.gz"
      sha256 "868ae86584436c261cd42eb662bab8548fecc5ba2f6b7138eaf4b28a344e767b"
    end
    on_intel do
      url "https://github.com/callmegautam/axo/releases/download/v1.0.0/axo_darwin_amd64.tar.gz"
      sha256 "1eee1ee9ebf24523213a10c4a8808f9d56ea5bebb164e0aafccadb5252e7ac50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/callmegautam/axo/releases/download/v1.0.0/axo_linux_arm64.tar.gz"
      sha256 "36f2e295511ded47ac58b11603bc8f9add9f0cf0dc7316e82579a5952521cd8c"
    end
    on_intel do
      url "https://github.com/callmegautam/axo/releases/download/v1.0.0/axo_linux_amd64.tar.gz"
      sha256 "103615e68b03d9f4ca2c1bf22569fc8f0fc205653e1867fce455acb0c20da1f4"
    end
  end

  def install
    bin.install "axo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axo --version")
  end
end
