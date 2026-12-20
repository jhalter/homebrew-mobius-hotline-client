class MobiusHotlineClient < Formula
  desc "Cross-platform command-line Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "e0237ac8a4c404f6360097a829cc3c329702b156029a6e4180e4507a1b89b97a"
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
