class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.6dbffe86/kogen-v0.1.0-dev.6dbffe86-linux-x86_64.tar.gz"
  version "0.1.0-dev.6dbffe86"
  sha256 "1ab6d5f592e37adfa9d693d75018a6397f9a4143db0f26b898eff8f87c3dd9b4"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.6dbffe86/kogen-v0.1.0-dev.6dbffe86-darwin-arm64.tar.gz"
      sha256 "0641409e1f9d7c566cd6a3ba293bf4a0d03948fe62e937a2e9d7f010085dbe7c"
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
