class Oltenrs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton Network, Daml & Splice"
  homepage "https://oltenrs.dev"
  version "0.9.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.6/oltenrs-v0.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "263b012dda1df586804dc88cc17c2b2cb0fb45b123d3ca307f70e53bef2715a2"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.6/oltenrs-v0.9.6-x86_64-apple-darwin.tar.gz"
      sha256 "19381b908bd5ec3472e6dabf8e330b49121b4959a4d71d7e8a13f5360495844a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.6/oltenrs-v0.9.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e46d27ca87a6b5c542cc237a1d643d9e65feabea9ff2e846d289b68b9ed9930a"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.6/oltenrs-v0.9.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76b71cbae1fc367ff4c2c1acfcbcc7b3d4a75d939f0e5941741502edf8b8ee38"
    end
  end

  def install
    bin.install "oltenrs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.6", shell_output("#{bin}/oltenrs --version")
  end
end
