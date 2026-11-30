class Feluda < Formula
  desc "Terminal UI for the Feluda AI code reviewer"
  homepage "https://github.com/feluda-sh/cli"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.0/feluda-aarch64-apple-darwin.tar.xz"
      sha256 "1b7a0287e2825efdacf8a5bef60025c1a4ae9f196411f8bb6bd776701939c7f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.0/feluda-x86_64-apple-darwin.tar.xz"
      sha256 "f44e0c3961713c9bf53c222211f394ff4467eba4d7a3d154c310cba65884c226"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.0/feluda-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "345a28ec264118c83a55bbcf3e096cb10250ca62c6891278850e341cefaca6d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.0/feluda-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fa0711a441d00f7d184cc21c048e7d29902ffd7aa3059a0617eb9d0e8a8524f2"
    end
  end
  license "Apache-2.0"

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
      bin.install "feluda"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "feluda"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "feluda"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "feluda"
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
