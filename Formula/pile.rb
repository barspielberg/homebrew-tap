class Pile < Formula
  desc "Terminal PR board for GitHub"
  homepage "https://github.com/barspielberg/pr-pile"
  version "0.3.0"
  license all_of: ["MIT", "CC-BY-4.0"]
  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.0/pile_0.3.0_darwin_arm64.tar.gz"
      sha256 "8b17eebd974e2136ff908b9167d506d891dd7655b4137f94f47e73b6b5659b80"
    end
    on_intel do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.0/pile_0.3.0_darwin_amd64.tar.gz"
      sha256 "90449d5d34c62af888f8f31bb6683b9198a959e50bab8aa31c8aa5eeb0865c77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.0/pile_0.3.0_linux_arm64.tar.gz"
      sha256 "24002d94a50bf1e55988f31a77894067897414f3dc65be2369425fe3ef39da7b"
    end
    on_intel do
      url "https://github.com/barspielberg/pr-pile/releases/download/v0.3.0/pile_0.3.0_linux_amd64.tar.gz"
      sha256 "c4262fce0a827dd61ce83266ab61d9871231c583ac3b2129050c0800a1850713"
    end
  end

  def install
    bin.install "pile" => "pile"
  end

  test do
    output = shell_output("#{bin}/pile --version")
    assert_match "pile 0.3.0 (commit ", output
    assert_match "built ", output
    assert_match "Usage: pile", shell_output("#{bin}/pile --help")
  end
end
