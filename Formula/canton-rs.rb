class CantonRs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton & Splice"
  homepage "https://getcantonrs.dev"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.0/canton-rs-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e441ca17c6811aa455e4ecf142caf9d62d7db5d95eb18b612a92eb454495f71"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.0/canton-rs-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "98c33754006b554c39b011c8ccc0c81756c7e030defea50f5237a4b3b4896474"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.0/canton-rs-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04c48d3677726d72df81d48f9e2b7b37728c7a5d578345d84b6b6ee32ac1d99d"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.0/canton-rs-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce01df791c2976798d3d078c6ece98d9f708af8add6c3a8bcf3a4b0e15ccf674"
    end
  end

  def install
    bin.install "canton-rs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/canton-rs --version")
  end
end
