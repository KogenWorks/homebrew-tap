class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.1a469572/kogen-v0.1.0-dev.1a469572-linux-x86_64.tar.gz"
  version "0.1.0-dev.1a469572"
  sha256 "6b9c30308022f60718422051622edf11c4f41f045507d5497d78d627e485393c"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.1a469572/kogen-v0.1.0-dev.1a469572-darwin-arm64.tar.gz"
      sha256 "81dff9b5b945a3acd287d5ceea44227a60374220fea9133d5a965e815a8c2b9e"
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
