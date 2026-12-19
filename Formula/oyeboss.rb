class Oyeboss < Formula
  desc "Turn an idea into something real, in the AI tool you already use"
  homepage "https://oyeboss.build"
  url "https://registry.npmjs.org/oyeboss/-/oyeboss-0.351.0.tgz"
  sha256 "55c4928af1546b875b6a76196c56d2a4f695a880e1d62576be6d75aebb0b2404"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.351.0", shell_output("#{bin}/boss --version")
  end
end
