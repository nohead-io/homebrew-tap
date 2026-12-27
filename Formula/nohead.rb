class Nohead < Formula
  desc "Command-line interface for Nohead"
  homepage "https://nohead.io"
  url "https://registry.npmjs.org/@nohead/cli/-/cli-0.17.0.tgz"
  sha256 "de62775db65458b710ccb69a9371c6516fe2e70dc0e71f37f2f3c36d84bb2020"
  license "MIT"

  livecheck do
    url "https://registry.npmjs.org/@nohead/cli/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nohead --version")
  end
end
