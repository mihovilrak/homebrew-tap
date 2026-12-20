class Lensquery < Formula
  desc "Offline full-text search over the text inside your images. One binary, SQLite FTS5, no server."
  homepage "https://github.com/mihovilrak/lensquery"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.2/lensquery-aarch64-apple-darwin.tar.xz"
      sha256 "8be1290e1e1380feac0f9c72c821ac947eb5208602aec2727918008713636b44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.2/lensquery-x86_64-apple-darwin.tar.xz"
      sha256 "781d0d6622e9a0746ecd4e107380ad676a0d4e32c459363cfdba21f43374aa49"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.2/lensquery-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fbcd0c0238c34e3f08030a150c4cbfea4658981aecfd9a0272ac571c4ebc288e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.2/lensquery-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2f158227f56acd0b3ced74fd1650053f1605b8add42a3eb2c76959eb4d882769"
    end
  end
  license "MIT"
  depends_on "tesseract"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lensquery", "lq"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lensquery", "lq"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lensquery", "lq"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lensquery", "lq"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
