class Millwright < Formula
  desc "Define your software factory as code"
  homepage "https://github.com/liatrio-labs/millwright"
  version "0.0.32"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.32/millwright-cli-v0.0.32-aarch64-apple-darwin.tar.gz"
      sha256 "3f41d9bcab71824c03659df97fec713dc9837d5c9e16b1214fe5baa87142ffc3"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.32/millwright-cli-v0.0.32-x86_64-apple-darwin.tar.gz"
      sha256 "4f5802f2f86c03bf949d3f78707fab6aa08c01443682a2805050b70fd87c4449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.32/millwright-cli-v0.0.32-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e26d26ca5a370c4cd4fcd70fbca05d859933d09ac7044979e25f726e092fd11"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.32/millwright-cli-v0.0.32-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ddf0b2052a1ad61fc15a39f262dc949bd9a2efa628222abd60d71cacbc5c0595"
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
