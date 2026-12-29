class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.bb00378d/kogen-v0.1.0-dev.bb00378d-linux-x86_64.tar.gz"
  version "0.1.0-dev.bb00378d"
  sha256 "c75f86c9ecb9dc855f044cfb159cd0b0a08a8355d39cd9a85129a40c29e770bc"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.bb00378d/kogen-v0.1.0-dev.bb00378d-darwin-arm64.tar.gz"
      sha256 "df78ee37231469e450377c3edc1a2e8db2cd06be8e38a88aa4770de75c583c08"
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
