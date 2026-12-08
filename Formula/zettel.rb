class Zettel < Formula
  desc "Dein Einkaufszettel's command-line tool and MCP server for agents"
  homepage "https://deineinkaufszettel.de"
  version "0.1.5"

  on_macos do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.5/zettel-aarch64-apple-darwin.tar.gz"
      sha256 "ef4ef370f7392f7c7b10b018ab39f11e78fc1a84d3d300f9fb7c5d08243af172"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.5/zettel-x86_64-apple-darwin.tar.gz"
      sha256 "cbbfd708284ea012600495f32fc1433a67ccc8c9608f53dfa43f5a2dd652fdd5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.5/zettel-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bae2c84f3b90b8f8751fbcb498ec319a76425128dce1108dc72232707142b52"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.5/zettel-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b01ac7a56cb1c8cbff3ce4fa53486a7fb86b2b07290ecb32f246f288d497a2ea"
    end
  end

  def install
    bin.install "zettel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zettel --version")
  end
end
