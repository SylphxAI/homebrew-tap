class SylphxMigrate < Formula
  desc "Plan, lint and apply PostgreSQL schema migrations"
  homepage "https://github.com/SylphxAI/sylphx-migrate"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.2/sylphx-migrate-darwin-arm64.tar.gz"
      sha256 "38b8a43172491cd8622a20f04863b5fe6d346eba5d2cf8a3437e2294540e4bc6"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/archive/refs/tags/v0.2.2.tar.gz"
      sha256 "a50ab67f9c10332095879d8370afbf1e3e5b9b106007a911ab9cfbd99d21f7bd"

      # Intel Homebrew no longer provides bottles for the Rust build dependencies.
      resource "rust" do
        url "https://static.rust-lang.org/dist/2026-11-27/rust-1.100.1-x86_64-apple-darwin.tar.xz"
        sha256 "fcc73fde72f0b89120cf4a163cd0632da8c1b244a962af74c37ae7c330180de4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.2/sylphx-migrate-linux-arm64.tar.gz"
      sha256 "c85b4d1056c5ef524d9410b72dd6d447b2ca06e15a21e30ce16e51cc0d8a8e73"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.2.2/sylphx-migrate-linux-amd64.tar.gz"
      sha256 "c69a6c72afb7a975e303bd564c22f21446b130af781fb33fde977278c7b3afe9"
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
