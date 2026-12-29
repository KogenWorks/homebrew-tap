class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.9dc6b973/kogen-v0.1.0-dev.9dc6b973-linux-x86_64.tar.gz"
  version "0.1.0-dev.9dc6b973"
  sha256 "84b6310e1e4875d0a618ecb204cf514a12750fa008f7e039cbe732afbd6bd854"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.9dc6b973/kogen-v0.1.0-dev.9dc6b973-darwin-arm64.tar.gz"
      sha256 "5267ef1609dfd5aa123fbd3005b9db53b1b875e15eba827ada6b7d7c428ed9a1"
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
