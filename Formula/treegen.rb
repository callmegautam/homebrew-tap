class Treegen < Formula
  desc "Print a clean folder tree, or turn one back into files"
  homepage "https://github.com/callmegautam/treegen"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.0/treegen_darwin_arm64.tar.gz"
      sha256 "b8785fcfb1f083b32d01d98e5d9c46351897b445c1a103c7bc513f426e7c30c8"
    end
    on_intel do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.0/treegen_darwin_amd64.tar.gz"
      sha256 "bf9b92d93424bf9c7cd1014b5fc4ec70df2136252943d26aa3f09946a1925608"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.0/treegen_linux_arm64.tar.gz"
      sha256 "99d73ac0242c202add14653f39d015596e6b5be31552eb43d5f5f0165eb07522"
    end
    on_intel do
      url "https://github.com/callmegautam/treegen/releases/download/v0.2.0/treegen_linux_amd64.tar.gz"
      sha256 "f1a17a74e581d7e413b9e4c42952597e6bdf8dbd56f30f840d4518a9089d2efe"
    end
  end

  def install
    bin.install "treegen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/treegen --version")
  end
end
