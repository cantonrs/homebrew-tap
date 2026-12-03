class Oltenrs < Formula
  desc "Single-binary, zero-JVM Rust runtime for Canton Network, Daml & Splice"
  homepage "https://oltenrs.dev"
  version "0.9.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.3/oltenrs-v0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "314de632354ef29d12d54080877345c4c101437e362c29fc0a41ffe314813058"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.3/oltenrs-v0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "7f2d0e768f2075c79f2b2b934d5d3180a45927d8a46b855de453dd1bee5c49ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.3/oltenrs-v0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3c5cb05bd2e343ddfc7a1bb6bfe8d37ad6534519ed89198431b13ff56e3daa9d"
    else
      url "https://github.com/cantonrs/canton-rs/releases/download/v0.9.3/oltenrs-v0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c39073ae0be47e7041912cdfd7ecad9104cfa2e2bbaebf67daddf63934beb6e7"
    end
  end

  def install
    bin.install "oltenrs"
    bin.install_symlink "oltenrs" => "canton-rs"
    doc.install "LICENSE-APACHE", "NOTICE"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "0.9.3", shell_output("#{bin}/oltenrs --version")
  end
end
