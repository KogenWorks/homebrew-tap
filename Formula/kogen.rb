class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.fec59ef4/kogen-v0.1.0-dev.fec59ef4-linux-x86_64.tar.gz"
  version "0.1.0-dev.fec59ef4"
  sha256 "b07e85470ca0a171e00aaf634733c192776a2b9bd7e810952ca58553974bb773"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.fec59ef4/kogen-v0.1.0-dev.fec59ef4-darwin-arm64.tar.gz"
      sha256 "00525fbc580746d23805ac55b1d4299c0d06940d8aa2944b2cc96845e7c5da0c"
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
