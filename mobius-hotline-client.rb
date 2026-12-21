class MobiusHotlineClient < Formula
  desc "Cross-platform command-line Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "fa70055fdec80a0ba74f0a6b0d2c6f7e0a5986b9e8983f2dd0c131ab8cf1fcee"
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
