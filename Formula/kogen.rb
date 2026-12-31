class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.a526f391/kogen-v0.1.0-dev.a526f391-linux-x86_64.tar.gz"
  version "0.1.0-dev.a526f391"
  sha256 "d9c9c66676d6529fc2251151bb234de6e2fd238e766535d11b73b81172660516"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.a526f391/kogen-v0.1.0-dev.a526f391-darwin-arm64.tar.gz"
      sha256 "6a4799693cf5162173cadfc81bfb62a606e1eeae1b373975950b87f964e4fc5e"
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
