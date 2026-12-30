class Treegen < Formula
  desc "Print a clean folder tree, or turn one back into files"
  homepage "https://github.com/callmegautam/treegen"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.1/treegen_darwin_arm64.tar.gz"
      sha256 "9bb42286adcc4d3ff6c9b72b48c0f0c61b6a28e50317826834d04d0f6d84cea9"
    end
    on_intel do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.1/treegen_darwin_amd64.tar.gz"
      sha256 "5d80c4488d60c9c5ae9e422c71c6a101490515fbf06c72f4a0d4cda55ee28ade"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.1/treegen_linux_arm64.tar.gz"
      sha256 "455f3197f0be2dbd68478c9e945b2c33c7079e3d08d6412cbf7fa1e7cf2d87a2"
    end
    on_intel do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.1/treegen_linux_amd64.tar.gz"
      sha256 "23da5945885ee4ea3505a6abb4e79830c35d2ac54e379d01b33ef58ab15b39f1"
    end
  end

  def install
    bin.install "treegen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/treegen --version")
  end
end
