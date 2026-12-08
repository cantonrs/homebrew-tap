class Oltenrs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton Network, Daml & Splice"
  homepage "https://oltenrs.dev"
  version "0.9.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.5/oltenrs-v0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "8a94fd753b1a327db5550c82fa77175bfaa857c207bf86440ddc3e6237264542"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.5/oltenrs-v0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "0952fd0020aaa4d759670b0f28ed95e60c3cca6bed7e56912c0b612bf4b43e42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.5/oltenrs-v0.9.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9da58a3f12e86ea7e58e9ec1d15f21f7ee8d699b307cd6fd851f5a022a612ad6"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.5/oltenrs-v0.9.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14b5cbeefc8a44526d66e4e62ac567431c1760c6035e9ea84991a582efa61cbb"
    end
  end

  def install
    bin.install "oltenrs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.5", shell_output("#{bin}/oltenrs --version")
  end
end
