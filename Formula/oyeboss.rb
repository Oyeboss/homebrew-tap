class Oyeboss < Formula
  desc "Turn an idea into something real, in the AI tool you already use"
  homepage "https://oyeboss.build"
  url "https://registry.npmjs.org/oyeboss/-/oyeboss-0.349.0.tgz"
  sha256 "5a00495fcfd6bc26a8892cfcde78dd261ea080da97ec6960a82f4642750c1896"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.349.0", shell_output("#{bin}/boss --version")
  end
end
