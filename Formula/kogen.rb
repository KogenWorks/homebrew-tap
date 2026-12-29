class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.696d5722/kogen-v0.1.0-dev.696d5722-linux-x86_64.tar.gz"
  version "0.1.0-dev.696d5722"
  sha256 "2c9d839236fc8754e9d3da4ded5d772e281c516a20ae13e29f5ec0c1a96dcf71"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.696d5722/kogen-v0.1.0-dev.696d5722-darwin-arm64.tar.gz"
      sha256 "6c949db03faf79c810e93eafe683968e8dba3ac79371a991d8db85b94c16b0ee"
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
