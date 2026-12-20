class Lensquery < Formula
  desc "Offline full-text search over the text inside your images. One binary, SQLite FTS5, no server."
  homepage "https://github.com/mihovilrak/lensquery"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.1/lensquery-aarch64-apple-darwin.tar.xz"
      sha256 "0c4cfa8682edc0c71a7ded0eab38994cef9821b9199f940ca3c39eb34d41c0ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.1/lensquery-x86_64-apple-darwin.tar.xz"
      sha256 "ccdda8a9a9507e5e4f4d2383c095af1d65b7f461da16fc43f1ce93e7db77bea6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.1/lensquery-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2a57e6aadd571353c6466ca33d864b99132309571a8079826e0d6ba20a32b27b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mihovilrak/lensquery/releases/download/v0.1.1/lensquery-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8356e2743f8ac94747ca40e5bbe9e0397763d3593c321d2cfc0e8c926b683f28"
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
