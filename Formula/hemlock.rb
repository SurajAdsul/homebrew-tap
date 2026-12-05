class Hemlock < Formula
  desc "A suite of Rex terminal features in one binary, starting with a prompt library popup"
  homepage "https://github.com/SurajAdsul/hemlock-rex"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.0/hemlock-rex-aarch64-apple-darwin.tar.xz"
      sha256 "ee46cd14fb78c88653b6fad849102e37a532e0f46655ac50d8eda8e736d7960b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.0/hemlock-rex-x86_64-apple-darwin.tar.xz"
      sha256 "5e634f231ca0c2c9d667eb9df4c95adfe808b8dbff57f7b352bb716ae137706a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.0/hemlock-rex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "87b8b0049abc353b61cb606b26bc3deaf29e6c3bc4176f457ebe188f444eea8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.0/hemlock-rex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7cca0d302134dc384e4c08ca2c107120adbc42c862c5d7185ad97035ac149379"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "hemlock"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "hemlock"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hemlock"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hemlock"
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
