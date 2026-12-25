class Oyeboss < Formula
  desc "Turn an idea into something real, in the AI tool you already use"
  homepage "https://oyeboss.build"
  url "https://registry.npmjs.org/oyeboss/-/oyeboss-0.353.0.tgz"
  sha256 "60037b0434389c28a4d31bf2f73725bfeb1ad56831310e48fe5064f4641152d5"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.353.0", shell_output("#{bin}/boss --version")
  end
end
