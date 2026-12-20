class MobiusHotlineClient < Formula
  desc "CLI Hotline client"
  homepage "https://github.com/jhalter/mobius-hotline-client"
  url "https://github.com/jhalter/mobius-hotline-client/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "29f9b53896d0bfa5222f2ea7c2da5aa037cee62ff252418f543fcf27f6427af0"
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
