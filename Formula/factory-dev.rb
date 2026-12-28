class FactoryDev < Formula
  desc "Development build of the Factorio software factory CLI"
  homepage "https://github.com/liatrio-labs/factorio"
  url "ssh://git@github.com/liatrio-labs/factorio.git",
      revision: "d3e667652663378e69d8298ed7976834b3043ca6"
  version "0.0.52387691941"
  head "ssh://git@github.com/liatrio-labs/factorio.git", branch: "dev"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "packages/factory"), "--bin", "factory"
    (bin/"factory").rename bin/"factory-dev"
  end

  test do
    assert_match "factory validate", shell_output("#{bin}/factory-dev validate --help")
  end
end
