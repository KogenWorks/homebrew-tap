class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.aeda4521/kogen-v0.1.0-dev.aeda4521-linux-x86_64.tar.gz"
  version "0.1.0-dev.aeda4521"
  sha256 "bcd561e107512fbd5ec56e5c1d3d6ef38945b7260297f5313c7f7fb3b2fed135"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.aeda4521/kogen-v0.1.0-dev.aeda4521-darwin-arm64.tar.gz"
      sha256 "52741a7b7e5aef8b297a40a8497533afe13f406e4681f70b4b57996a1f57ea6f"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    (lib/"kogen").install "bin", "docs", "lib", "licenses", "README.md", "LICENSE", "NOTICE"
    (lib/"kogen/node-path").write "#{formula_opt_bin("node")}/node\n"
    bin.install_symlink lib/"kogen/bin/kogen"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/kogen version")
  end
end
