class Archlens < Formula
  desc "Generate architectural views from lightweight specifications"
  homepage "https://github.com/archlens/ArchLens"
  url "https://github.com/archlens/ArchLensGo/archive/refs/tags/v1.0.2.tar.gz"
  
  sha256 "5fbc4d3493a0b0437ebfd27b742f74becfac113f8e2e7951251befbc2faba926"
  license "MIT"

  depends_on "go" => :build

def install
  system "go", "build", *std_go_args(ldflags: "-s -w")
end

  test do
    system "#{bin}/archlens"
  end
end
