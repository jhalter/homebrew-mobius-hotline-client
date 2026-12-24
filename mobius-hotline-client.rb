class MobiusHotlineClient < Formula
  desc "Cross-platform command-line Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "656e16d652f0cf5c6d4e59417c4abd8ffcc59b8b04f7ff8eea7f238a2e91671a"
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
