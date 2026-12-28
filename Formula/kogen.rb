class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.0c077f2a/kogen-v0.1.0-dev.0c077f2a-linux-x86_64.tar.gz"
  version "0.1.0-dev.0c077f2a"
  sha256 "61eee1ec98d15478737fbbb4fee2a693bbb7c2e13ae1dd497faf218f67cf8fc2"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.0c077f2a/kogen-v0.1.0-dev.0c077f2a-darwin-arm64.tar.gz"
      sha256 "2b49a430578f0775a77bb9a87c7bbf2acd79524c4ea632f332ccbfe7c0b1df66"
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
