class Hemlock < Formula
  desc "A suite of Rex terminal features in one binary, starting with a prompt library popup"
  homepage "https://github.com/SurajAdsul/hemlock-rex"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.1/hemlock-rex-aarch64-apple-darwin.tar.xz"
      sha256 "acf43b8eb097e776b8477ee6371d1f8522f22be5469beab13359f731f072f81b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.1/hemlock-rex-x86_64-apple-darwin.tar.xz"
      sha256 "0c9a40fd2954117e1155fc7af649cbffbb494cfce02e64510784e389646ba250"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.1/hemlock-rex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5d7db7a63fc63bdeede5cf71effb32ea27dbbe814432810d061b1bde68d1841"
    end
    if Hardware::CPU.intel?
      url "https://github.com/SurajAdsul/hemlock-rex/releases/download/v0.1.1/hemlock-rex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1ee158a499bc60517751266d71e81dc58201549a722985e3b7a4b3b8a04682d6"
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
