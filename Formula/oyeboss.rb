class Oyeboss < Formula
  desc "Turn an idea into something real, in the AI tool you already use"
  homepage "https://oyeboss.build"
  url "https://registry.npmjs.org/oyeboss/-/oyeboss-0.352.0.tgz"
  sha256 "0bed2fdbd68cd6c173d645e173d1bfc731c6504f5edd143c5468852a25472b0f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.352.0", shell_output("#{bin}/boss --version")
  end
end
