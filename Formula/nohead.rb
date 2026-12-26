class Nohead < Formula
  desc "Command-line interface for Nohead"
  homepage "https://nohead.io"
  url "https://registry.npmjs.org/@nohead/cli/-/cli-0.15.0.tgz"
  sha256 "933510637b976b5123184379de9d664d6e762d04aaeeb3e9811c6331220c612d"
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
