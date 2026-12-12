class Plumb < Formula
  desc "Top-down verifier for physical correspondence, observational constraints, and explicit assumption lineage"
  homepage "https://plumb-lang.sh"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/plumblang/plumb/releases/download/v0.4.0/plumb-aarch64-apple-darwin.tar.xz"
      sha256 "3332c3e2ab8b4988dd2ee0bacc36bbd86a234705423d15cddf92158ef0ededa9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/plumblang/plumb/releases/download/v0.4.0/plumb-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "946c3531c975307b3772db443e86ab7d26dc8dc6c0e04137215d2356d4a3eb40"
    end
    if Hardware::CPU.intel?
      url "https://github.com/plumblang/plumb/releases/download/v0.4.0/plumb-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c9d02ed22482e08aa22a804cffe0c09e3670968ceabd36210ca3d7033b20a723"
    end
  end
  license "BSD-3-Clause"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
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
      bin.install "plumb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "plumb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "plumb"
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
