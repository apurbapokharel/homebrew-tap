class Sai < Formula
  desc "Manage and move Claude Code conversations across machines over ssh"
  homepage "https://github.com/apurbapokharel/seamless-ai-anywhere"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/apurbapokharel/seamless-ai-anywhere/releases/download/v0.1.3/sai-aarch64-apple-darwin.tar.xz"
      sha256 "08728b59a6d0d696f041c6a1c72f7a3c55646e68b06ad81b4422330c879694f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/apurbapokharel/seamless-ai-anywhere/releases/download/v0.1.3/sai-x86_64-apple-darwin.tar.xz"
      sha256 "febff5879f717cfd9986c4fc29d6cc52b344a19c0acf7362501595bb2029277c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/apurbapokharel/seamless-ai-anywhere/releases/download/v0.1.3/sai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "92c051a3ea47adeb060f1316440723fdb12463271513ea51809dfa02179ca283"
    end
    if Hardware::CPU.intel?
      url "https://github.com/apurbapokharel/seamless-ai-anywhere/releases/download/v0.1.3/sai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b3c6102917fbdf2c95f2572da8e0a9ea480a66001f089f6de5be24d270ce7a3f"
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
      bin.install "sai"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sai"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sai"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sai"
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
