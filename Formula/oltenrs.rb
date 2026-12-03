class Oltenrs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton Network, Daml & Splice"
  homepage "https://oltenrs.dev"
  version "0.9.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.4/oltenrs-v0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "f354d0600c814f98dc29cc3eed927745101e64714f0e92c7410c7cfa4338a84d"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.4/oltenrs-v0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "c97175feae948985291781ae308acea0cfc2d12a6343705619f4e59386a1f402"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.4/oltenrs-v0.9.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ceca7cdf25a0bc5f467b55d4150238e85d1607cc8b77419d3bebc7af00887f79"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.4/oltenrs-v0.9.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "08ee139546d896da429029e8cc93d1de18452ae8d6c513270214e4e583d94fcb"
    end
  end

  def install
    bin.install "oltenrs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.4", shell_output("#{bin}/oltenrs --version")
  end
end
