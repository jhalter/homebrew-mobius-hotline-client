class MobiusHotlineClient < Formula
  desc "Cross-platform command-line Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "23b39b675d1c1b377b5e6a98c692cd1dbd285d87955a36aab7809fcd18c9d173"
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
