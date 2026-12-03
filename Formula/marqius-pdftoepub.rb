# Marqius PDF to EPUB for the tap marqiushq/homebrew-tap: brew install marqiushq/tap/marqius-pdftoepub
# make-homebrew writes the version and each sha256 from the release's SHA256SUMS.
class MarqiusPdftoepub < Formula
  desc "Turn print PDFs into reflowable EPUB 3, HTML or Markdown"
  homepage "https://marqius.com/pdf-to-epub/"
  url "https://github.com/marqiushq/marqius-pdftoepub/releases/download/v0.1.0-beta.1/marqius-pdftoepub-linux-x86_64"
  version "0.1.0-beta.1"
  sha256 "58b031a0e8853b24df89023f4fb0afa2ed1edaf74d7cea50334555ab8ed59ab7"
  license :cannot_represent

  # every release, pre-releases included, from the public repository's tags
  livecheck do
    url "https://github.com/marqiushq/marqius-pdftoepub.git"
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/marqiushq/marqius-pdftoepub/releases/download/v0.1.0-beta.1/marqius-pdftoepub-macos-arm64"
      sha256 "8bb449176b9e999bb77efbadc78e1457425a79c88acf1dde27d5fcd9757e2417"
    end

    # the macOS build is for Apple silicon only
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/marqiushq/marqius-pdftoepub/releases/download/v0.1.0-beta.1/marqius-pdftoepub-linux-arm64"
      sha256 "1e4e573d0b5c0a3f5956840b34161d0507ce7ab5d388aebc167cc6b21ce9775a"
    end
  end

  def install
    program = Dir["marqius-pdftoepub-*"].first
    chmod 0755, program
    bin.install program => "pdftoepub"
  end

  test do
    assert_equal "marqius-pdftoepub #{version}", shell_output("#{bin}/pdftoepub --version").strip
  end
end
