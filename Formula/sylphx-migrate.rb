# Release formula for SylphxAI/sylphx-migrate v0.1.0.
class SylphxMigrate < Formula
  desc "Zero-lock-in PostgreSQL migration engine, AST linter, and MCP server"
  homepage "https://github.com/SylphxAI/sylphx-migrate"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/SylphxAI/sylphx-migrate/releases/download/v0.1.0/sylphx-migrate-darwin-arm64.tar.gz"
      sha256 "b91bbf06852ec15563efcf12e52c76ca5cc99216bdb5441279f419be2bcaf97a"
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
    bin.install "sylphx-migrate"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sylphx-migrate --version")
  end
end
