class CantonRs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton & Splice"
  homepage "https://getcantonrs.dev"
  version "0.9.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.1/canton-rs-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "b9a044c601542c945cf8113f579a9682240852522ed191f597968f1804810c8a"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.1/canton-rs-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "69099350f0b67f4d3c5b5a9420376849ecbade221cf88f5105bf25500e677541"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.1/canton-rs-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32c06bd6936d8513f3e9dab9864c6159d88cdaa706b42604a1b134d1b95862c5"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.1/canton-rs-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82af3103f085034a1e84ac304bcd91767237f93df7e310b13b14d2481c2a2bff"
    end
  end

  def install
    bin.install "canton-rs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.1", shell_output("#{bin}/canton-rs --version")
  end
end
