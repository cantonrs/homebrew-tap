class CantonRs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton & Splice"
  homepage "https://getcantonrs.dev"
  version "0.9.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.2/canton-rs-v0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "6190fee51e4990d215b9c98288c0d0405a08326b2f392623857a8359a10ea837"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.2/canton-rs-v0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "a3315e9858c02339ddf0e82b447649c82eb29be1aa3f16f4e14c7c1ac9439074"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.2/canton-rs-v0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ba5c6f690ba2721981aa9068b4ba9f0658dd621e6f777ccdee0376bb3ddb0459"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.2/canton-rs-v0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4acf2c07b1ab4f5cc8f7066fc6a5ef42bdaae2b90ae4112bec4fa2a3d15e4bd"
    end
  end

  def install
    bin.install "canton-rs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.2", shell_output("#{bin}/canton-rs --version")
  end
end
