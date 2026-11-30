class Feluda < Formula
  desc "Terminal UI for the Feluda AI code reviewer"
  homepage "https://github.com/feluda-sh/cli"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.1/feluda-aarch64-apple-darwin.tar.xz"
      sha256 "4a058a99c48d31a4d22f81b8ef213ecf24649d81ce23e1749786c6bd30eb0a92"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.1/feluda-x86_64-apple-darwin.tar.xz"
      sha256 "892df8ff2ff62ef3e47de5a8b59a65f772b7570ff1f8ac79e34c4d5faf85cdb5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.1/feluda-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8aac77da7acba7389989edd071d3a87480c2da11b64c750f3d80138737427430"
    end
    if Hardware::CPU.intel?
      url "https://github.com/feluda-sh/feluda-releases/releases/download/v1.0.1/feluda-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ff515dfdff782f55adc428298ee31c582468bdf33de146a7dcad6741d4e14858"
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
