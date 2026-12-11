class Millwright < Formula
  desc "Define your software factory as code"
  homepage "https://github.com/liatrio-labs/millwright"
  version "0.0.34"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.34/millwright-cli-v0.0.34-aarch64-apple-darwin.tar.gz"
      sha256 "8b3a9bfca9aada6c609a0fcba9589938fbb77f9094a1646562bd0d02fbc02cc3"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.34/millwright-cli-v0.0.34-x86_64-apple-darwin.tar.gz"
      sha256 "4f8d4f629c12edd29de51ce7d074f9b5957c37f25259a53484f55a8c021d9136"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.34/millwright-cli-v0.0.34-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1862d12e5041e2479ff49f31130ca15b130edc6f769914468c07f933a83dde9b"
    end
    on_intel do
      url "https://github.com/liatrio-labs/millwright/releases/download/v0.0.34/millwright-cli-v0.0.34-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf208a7488332eb0d5424be8a960be9c51c1e90495dede9d05b63737ce4bfa2f"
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
