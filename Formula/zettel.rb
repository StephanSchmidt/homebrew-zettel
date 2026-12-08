class Zettel < Formula
  desc "Dein Einkaufszettel's command-line tool and MCP server for agents"
  homepage "https://deineinkaufszettel.de"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.4/zettel-aarch64-apple-darwin.tar.gz"
      sha256 "b33a28208f61341ddf34b15e4f25d9a0b1c1675672512d6ad75ee0bcb7858c0f"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.4/zettel-x86_64-apple-darwin.tar.gz"
      sha256 "6a1aa4cdcb7883722d97d8ff52f30a61cdb868dc537d24eb5a7d0a78fbd025e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.4/zettel-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e20e2b10f4f4dcbc9d3e50a5f9afbd7489cc7feb302ffdcd87aa2f03169a4561"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.4/zettel-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8c6589813e96f273d2508c8418e834e96abd8c185ed100c33d6c1b8ce79adaff"
    end
  end

  def install
    bin.install "zettel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zettel --version")
  end
end
