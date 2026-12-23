class MobiusHotlineClient < Formula
  desc "Cross-platform command-line Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "1525b611ac0cf86251f6923fadbfea27bce5d07c961006bdd5fe221630d1e0ac"
  license "MIT"
  head "https://github.com/jhalter/mobius-hotline-client.git", branch: "master"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}")
  end

  test do
    assert_match "Path to config file", shell_output("#{bin}/mobius-hotline-client -h 2>&1")
  end
end
