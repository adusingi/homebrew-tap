class Meet < Formula
  desc "Plan meetings across time zones from the terminal, offline"
  homepage "https://meeting.mobayilo.com"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/adusingi/world-time/releases/download/meet-cli-v0.1.0/meet-cli-aarch64-apple-darwin.tar.xz"
      sha256 "c025733dc6a2f40a0cf378a66d30fe42434c859b8f0be5fe4390955a478f0d75"
    end
    if Hardware::CPU.intel?
      url "https://github.com/adusingi/world-time/releases/download/meet-cli-v0.1.0/meet-cli-x86_64-apple-darwin.tar.xz"
      sha256 "290ce9c79ae57a1098778126aad9d670f372bb6245e410961bf1b45c6559ffed"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/adusingi/world-time/releases/download/meet-cli-v0.1.0/meet-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4bf38c44997c16e9045274d8812d03a56770b238d46b8b2dabfba51234d825a2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/adusingi/world-time/releases/download/meet-cli-v0.1.0/meet-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3ba66b1ccba67deb7cb4d441b1671202c090a8c7eaef4b437cb25d62c77dcd56"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "meet"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "meet"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "meet"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "meet"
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
