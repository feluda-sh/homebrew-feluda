class Feluda < Formula
  desc "Terminal UI for the Feluda AI code reviewer"
  homepage "https://github.com/feluda-sh/cli"
  version "1.0.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.4/feluda-aarch64-apple-darwin.tar.xz"
      sha256 "579d26c8d8d5acabf4c22cda0f5d304af6f1e9b8f03297644529dcc9203dd51c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.4/feluda-x86_64-apple-darwin.tar.xz"
      sha256 "d014e95be9bc6227f46426483e1dd398a9751ec5e812c7abac4d7c5cf75462ae"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.4/feluda-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "685aa28ad6a6fec92030ea5d95a545be06bbaf79c08bdec1fffd5b8708c43f1a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.4/feluda-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1da2c56929fbf2163b441ac03adcddcf8cb00f3b7ecdaa3642b18cce4b90eebf"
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
