class Millwright < Formula
  desc "Define your software factory as code"
  homepage "https://github.com/liatrio-labs/millwright"
  version "0.0.31"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.31/millwright-cli-v0.0.31-aarch64-apple-darwin.tar.gz"
      sha256 "1def8cc8ce53a654e4b40f12039b393c2f85fecebbe6f8b8cecbcd0aabeba931"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.31/millwright-cli-v0.0.31-x86_64-apple-darwin.tar.gz"
      sha256 "cc05dc3a6a036440fbab752237223b54a1b878f4cfd325ccc9dd7d174299293a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.31/millwright-cli-v0.0.31-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b0e1996746ace5d3b33f734ded9e00a523291f4c41c042c8bd3fcee1147797f"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.31/millwright-cli-v0.0.31-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65ada54d315a8051bdb1ffc213ef94e21eb13a6fd7f2c9e84cf24b53825f863e"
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
