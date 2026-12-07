class Mddog < Formula
  desc "Terminal Markdown viewer that draws real fonts, diagrams, and math"
  homepage "https://mddog.pages.dev"
  url "https://github.com/qu8n/mddog/archive/refs/tags/v1.12.0.tar.gz"
  sha256 "72387f09a6a8ad4bf0c68459a58c098eb78e65eaf2dfc67bed1381ff302fa23c"
  license "MIT"
  head "https://github.com/qu8n/mddog.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "mdd #{version}", shell_output("#{bin}/mdd --version")

    (testpath/"test.md").write <<~MARKDOWN
      # Hello

      Some *text* and `code`.

      | a | b |
      |---|---|
      | 1 | 2 |
    MARKDOWN

    system bin/"mdd", "--render", testpath/"out.png", "--cols", "40", "--rows", "10",
                      "--theme", "light", testpath/"test.md"
    assert_equal "\x89PNG".b, File.binread(testpath/"out.png", 4)
  end
end
