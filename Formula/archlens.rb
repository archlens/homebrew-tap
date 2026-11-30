class Archlens < Formula
  desc "Generate architectural views from lightweight specifications"
  homepage "https://github.com/archlens/ArchLens"
  url "https://github.com/archlens/ArchLensGo/archive/refs/tags/v1.0.0.tar.gz"
  
  sha256 "50f7166869c0adc32656319290978bd25bd2b0917f86157ec1a0ccc445efcb8e"
  license "MIT"

  depends_on "go" => :build

def install
  system "go", "build", *std_go_args(ldflags: "-s -w")
end

  test do
    system "#{bin}/archlens"
  end
end
