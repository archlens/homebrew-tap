class Archlens < Formula
  desc "Generate architectural views from lightweight specifications"
  homepage "https://github.com/archlens/ArchLens"
  url "https://github.com/archlens/ArchLensGo/archive/refs/tags/v1.0.1.tar.gz"
  
  sha256 "7533a0afb718f810a3adbc6c652b1a72fb699f8cbf04d7b0763828c365cd9103"
  license "MIT"

  depends_on "go" => :build

def install
  system "go", "build", *std_go_args(ldflags: "-s -w")
end

  test do
    system "#{bin}/archlens"
  end
end
