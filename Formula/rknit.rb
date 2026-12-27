class Rknit < Formula
  desc "Save web pages to a local library and export books as EPUB or Markdown"
  homepage "https://github.com/ReadKnit/rknit"
  url "https://github.com/ReadKnit/rknit/archive/refs/tags/v0.0.8.tar.gz"
  sha256 "b5ae52e23e47dde02dd1d5166d50c7ce734094208dc7686188e5af842c1f4d5d"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "rknit")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rknit --version")
    assert_equal [], JSON.parse(shell_output("#{bin}/rknit --library #{testpath}/books.sqlite list --json"))
  end
end
