class Fact < Formula
  desc "Define your software factory as code"
  homepage "https://github.com/liatrio-labs/fact"
  version "0.0.35"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liatrio-labs/fact/releases/download/v0.0.35/fact-cli-v0.0.35-aarch64-apple-darwin.tar.gz"
      sha256 "e2d993a5ddf4b10724eb6a904d68c34dac1b97207d0bdc1c775bd47a4b0a6652"
    end
    on_intel do
      url "https://github.com/liatrio-labs/fact/releases/download/v0.0.35/fact-cli-v0.0.35-x86_64-apple-darwin.tar.gz"
      sha256 "19bf00df4c298692bb73ff32b9daa93eddbc53c95e03dbbe9f07f3c034610353"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liatrio-labs/fact/releases/download/v0.0.35/fact-cli-v0.0.35-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f0ce9cf4fc5bb33ddb9802d9d1e17868f4379dbb40bf376abbe0a4efd74306f0"
    end
    on_intel do
      url "https://github.com/liatrio-labs/fact/releases/download/v0.0.35/fact-cli-v0.0.35-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a92186b4151beeef1aae091979e5410fa239c1eba60fc0be460558cd0e42647"
    end
  end

  def install
    # Homebrew enters a lone top-level directory of the archive; look in both places to be safe.
    bin.install Dir["{.,*}/fact"].first
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fact --version")
  end
end
