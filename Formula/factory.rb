class Factory < Formula
  desc "Validate and manage Factorio software factories"
  homepage "https://github.com/liatrio-labs/factorio"
  url "ssh://git@github.com/liatrio-labs/factorio.git",
      tag:      "factory-v0.16.0",
      revision: "05f878faa4e365db3ef841a3b1a0547b6ea9f6d5"
  version "0.16.0"

  depends_on "go" => :build

  def install
    cd "packages/factory" do
      system "go", "build", *std_go_args, "-buildvcs=false", "-mod=readonly", "."
    end
  end

  test do
    assert_match "factory validate", shell_output("#{bin}/factory validate --help")
  end
end
