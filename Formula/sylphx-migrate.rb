class SylphxMigrate < Formula
  desc "Plan, lint and apply PostgreSQL schema migrations"
  homepage "https://github.com/SylphxAI/sylphx-migrate"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.1.0/sylphx-migrate-darwin-arm64.tar.gz"
      sha256 "b91bbf06852ec15563efcf12e52c76ca5cc99216bdb5441279f419be2bcaf97a"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/archive/refs/tags/v0.1.0.tar.gz"
      sha256 "38e28d2266a896f09bc2ae5fce868acdec1a198c24412885c1f3fcb957750fe0"

      # Intel Homebrew no longer provides bottles for the Rust build dependencies.
      resource "rust" do
        url "https://static.rust-lang.org/dist/2026-11-27/rust-1.100.1-x86_64-apple-darwin.tar.xz"
        sha256 "fcc73fde72f0b89120cf4a163cd0632da8c1b244a962af74c37ae7c330180de4"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.1.0/sylphx-migrate-linux-arm64.tar.gz"
      sha256 "3128d1eb9c647188482ac857f9580d18630faad5f214d1e1841ee673936580a0"
    end

    on_intel do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.1.0/sylphx-migrate-linux-amd64.tar.gz"
      sha256 "6c02a8acefbf4912359b4542055b89d9b04226d8c55905ae41c9b1236b17cf09"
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
