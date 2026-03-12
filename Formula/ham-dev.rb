class HamDev < Formula
  desc "Hierarchical Agent Memory — reduce AI agent token spend with scoped context"
  homepage "https://goham.dev"
  url "https://registry.npmjs.org/ham-dev/-/ham-dev-0.1.1.tgz"
  sha256 "fed4da265e5d3701ff1a5f7345cb21ca92b06a990e1df0886b262cc7e7286deb"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "ham", shell_output("#{bin}/ham --help 2>&1", 1)
  end
end
