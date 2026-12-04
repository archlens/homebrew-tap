class Archlens < Formula
  desc "Generate architectural views from lightweight specifications"
  homepage "https://github.com/archlens/ArchLens"
  url "https://github.com/archlens/ArchLensGo/archive/refs/tags/v1.0.3.tar.gz"
  
  sha256 "500f7c770fd75729969c97aedb4fb2425f3931b913bac078542aa0a279843064"
  license "MIT"

  depends_on "go" => :build

def install
  system "go", "build", *std_go_args(ldflags: "-s -w")
end

  test do
    system "#{bin}/archlens"
  end
end
