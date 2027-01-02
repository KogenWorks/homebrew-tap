class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.744616b7/kogen-v0.1.0-dev.744616b7-linux-x86_64.tar.gz"
  version "0.1.0-dev.744616b7"
  sha256 "969a9156bb06662328f49189903d2623846e7ea3bc91c761aa4b22a7ef9d37da"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.744616b7/kogen-v0.1.0-dev.744616b7-darwin-arm64.tar.gz"
      sha256 "f7f6b7b70615e6454482de9688cd3984b5ab8177e3e35997383f506be0147d97"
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
