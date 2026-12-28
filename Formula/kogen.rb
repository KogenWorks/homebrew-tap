class Kogen < Formula
  desc "Takes one requested feature through shaping, building, verifying and committing"
  homepage "https://kogen.dev"
  url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.3c40ca74/kogen-v0.1.0-dev.3c40ca74-linux-x86_64.tar.gz"
  version "0.1.0-dev.3c40ca74"
  sha256 "03aab5f0e25b6e8d992285b82e3da69fa13abe6cfab7726d66ad7fb86cb0eca4"
  license "Apache-2.0"

  depends_on "node"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/KogenWorks/kogen/releases/download/v0.1.0-dev.3c40ca74/kogen-v0.1.0-dev.3c40ca74-darwin-arm64.tar.gz"
      sha256 "c78568dd07f54c25be7bade2560f304d31a4eb37bc4d4a53129d52819db417af"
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
