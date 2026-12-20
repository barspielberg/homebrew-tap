class Pile < Formula
  desc "Terminal PR board for GitHub"
  homepage "https://github.com/barspielberg/pr-pile"
  version "0.3.1"
  license all_of: ["MIT", "CC-BY-4.0"]
  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.1/pile_0.3.1_darwin_arm64.tar.gz"
      sha256 "3e619cee301ce9a054874decdea7c652b5508dadb0b2275a91c6a5ebf1d1f338"
    end
    on_intel do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.1/pile_0.3.1_darwin_amd64.tar.gz"
      sha256 "31cf8e2d82afe6d9f5dd23185e14ccd482bf04728adafd7a6e848b6a7c74e0b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.1/pile_0.3.1_linux_arm64.tar.gz"
      sha256 "4559dc8a1095dfd2908bea9f680af2fd099fbe032c95f2f551c495f508862a42"
    end
    on_intel do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.1/pile_0.3.1_linux_amd64.tar.gz"
      sha256 "f198233eef4be74d0a804a37c7a60d07dd5ea6f4e3e9800df08b145a5ad563a8"
    end
  end

  def install
    bin.install "pile" => "pile"
  end

  test do
    output = shell_output("#{bin}/pile --version")
    assert_match "pile 0.3.1 (commit ", output
    assert_match "built ", output
    assert_match "Usage: pile", shell_output("#{bin}/pile --help")
  end
end
