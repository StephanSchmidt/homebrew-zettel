class Zettel < Formula
  desc "Dein Einkaufszettel's command-line tool and MCP server for agents"
  homepage "https://deineinkaufszettel.de"
  version "0.1.6"

  on_macos do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.6/zettel-aarch64-apple-darwin.tar.gz"
      sha256 "0208cf43e0763ea03bb8da68db9c89f1e1ca020a6e741ad4965a77132a053f07"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.6/zettel-x86_64-apple-darwin.tar.gz"
      sha256 "f3c789ce8215bbd20f98db6c02be32aaf743e8caaa6ffaaf7108bda494043c98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.6/zettel-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61bd0c17c6141cf3e53864f80b3074b2c0cbe7d1ecf8316f3cc0e59c19ddf668"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.6/zettel-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4160f993413b316c25347fa88a1c53c3c8014a1c2086613583f72ab59643fc77"
    end
  end

  def install
    bin.install "zettel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zettel --version")
  end
end
