class SylphxMigrate < Formula
  desc "Plan, lint and apply PostgreSQL schema migrations"
  homepage "https://github.com/SylphxAI/sylphx-migrate"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.1/sylphx-migrate-darwin-arm64.tar.gz"
      sha256 "ee85ca90b003f7abab8e99b93b4bb4db9835849b9ed3733b74bf0a96a88a460f"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/archive/refs/tags/v0.2.1.tar.gz"
      sha256 "f007e5018f18e4637fe888a9fe268ec8aba2ca75a9e86252df64b04de2b9fc88"

      # Intel Homebrew no longer provides bottles for the Rust build dependencies.
      resource "rust" do
        url "https://static.rust-lang.org/dist/2026-11-27/rust-1.100.1-x86_64-apple-darwin.tar.xz"
        sha256 "fcc73fde72f0b89120cf4a163cd0632da8c1b244a962af74c37ae7c330180de4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.1/sylphx-migrate-linux-arm64.tar.gz"
      sha256 "5b3ffe0ee93c452a0a1f4ef4143db475e3fc69479ee1eca0d74a8d104bac080f"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.1/sylphx-migrate-linux-amd64.tar.gz"
      sha256 "69a67bb13e4c5457a74cdfbdf5de38793262256761c60b1420f99f95a5973b7b"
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
