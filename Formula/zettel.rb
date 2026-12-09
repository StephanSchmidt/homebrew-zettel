class Zettel < Formula
  desc "Dein Einkaufszettel's command-line tool and MCP server for agents"
  homepage "https://deineinkaufszettel.de"
  version "0.1.7"

  on_macos do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.7/zettel-aarch64-apple-darwin.tar.gz"
      sha256 "e85483816dfd82a3d0ef3583de66c0740efe7f2b857e821ae78768d41f4b89c8"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.7/zettel-x86_64-apple-darwin.tar.gz"
      sha256 "9783273ee9c9e65c24d7ff6a3bcbf88f469c72ecf9eaf0bf7d55366b4df0388e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.7/zettel-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c38c171f3515cd76777243375f9866b94f11cf868c6ec17ea7b6d8160d7a2744"
    end
    on_intel do
      url "https://github.com/StephanSchmidt/homebrew-zettel/releases/download/v0.1.7/zettel-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0bc70b386f1fc438727953c1f896c689493e8a2370535ef6163e8fa4c6633b1f"
    end
  end

  def install
    bin.install "zettel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zettel --version")
  end
end
