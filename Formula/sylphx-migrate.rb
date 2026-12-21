class SylphxMigrate < Formula
  desc "Plan, lint and apply PostgreSQL schema migrations"
  homepage "https://github.com/SylphxAI/sylphx-migrate"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.0/sylphx-migrate-darwin-arm64.tar.gz"
      sha256 "c28d6cec4a3546e267ac16ed9e8c238563388e377fce7a4c8220983a8734c8c3"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/archive/refs/tags/v0.2.0.tar.gz"
      sha256 "1e6b42f99f49bd397f4ef767cb779ca2ea82c2ff855724e087f008510fbde4a7"

      # Intel Homebrew no longer provides bottles for the Rust build dependencies.
      resource "rust" do
        url "https://static.rust-lang.org/dist/2026-11-27/rust-1.100.1-x86_64-apple-darwin.tar.xz"
        sha256 "fcc73fde72f0b89120cf4a163cd0632da8c1b244a962af74c37ae7c330180de4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.0/sylphx-migrate-linux-arm64.tar.gz"
      sha256 "10d78b71806b469a6565b739797cdf43ed84af2ebe8ce88606b2864d8a89f86f"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.0/sylphx-migrate-linux-amd64.tar.gz"
      sha256 "845571c7e3c65b0e0cf64e6a3c2a5d6aca425312e88075275bddfb75a826355c"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.intel?
      toolchain = buildpath/"toolchain"
      resource("rust").stage do
        system "./install.sh", "--prefix=#{toolchain}", "--disable-ldconfig",
                               "--components=rustc,cargo,rust-std-x86_64-apple-darwin"
      end
      ENV.prepend_path "PATH", toolchain/"bin"
      system "cargo", "install", *std_cargo_args(path: "crates/sylphx-migrate")
    else
      bin.install "sylphx-migrate"
      doc.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.txt"
    end
  end

  test do
    assert_equal "sylphx-migrate #{version}", shell_output("#{bin}/sylphx-migrate --version").strip
  end
end
