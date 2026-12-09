class Millwright < Formula
  desc "Define your software factory as code"
  homepage "https://github.com/liatrio-labs/millwright"
  version "0.0.33"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.33/millwright-cli-v0.0.33-aarch64-apple-darwin.tar.gz"
      sha256 "76f8adf7d52168f5ea0c4dc2e67ba5d6a01f9b0dbf9bd7bebda90ee9d01b2c95"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.33/millwright-cli-v0.0.33-x86_64-apple-darwin.tar.gz"
      sha256 "5508c3ba921a47b58a6266d8c371767be9ce1eead456e03c21c07e04da547760"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.33/millwright-cli-v0.0.33-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a87fc84cbaeaf262546d05274e953654d7e73a039d1e424164a40bc0a00f8062"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.33/millwright-cli-v0.0.33-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f35a1b68deb8df27dc13e34bb1e2ac817b8006e2057237f41dae859969b94c68"
    end
  end

  def install
    # Homebrew enters a lone top-level directory of the archive; look in both places to be safe.
    bin.install Dir["{.,*}/mw"].first
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mw --version")
  end
end
