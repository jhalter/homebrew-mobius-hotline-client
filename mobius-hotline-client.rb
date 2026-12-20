class MobiusHotlineClient < Formula
  desc "CLI Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "e0237ac8a4c404f6360097a829cc3c329702b156029a6e4180e4507a1b89b97a"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-o", "mobius-hotline-client", "."
    bin.install "mobius-hotline-client" => "mobius-hotline-client"
    etc.install "mobius-client-config.yaml"  => "mobius-client-config.yaml" unless File.exist? etc/"mobius-client-config.yaml"
  end

  test do
    system "true"
  end
end
