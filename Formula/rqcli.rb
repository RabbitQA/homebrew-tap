class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "2.57.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.57.0/rqcli-2.57.0-darwin-arm64.tar.gz"
      sha256 "504f8e51a75c3ddd11f9c9415771045982edb74f95bb5e870919ea5f75f53df8"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.57.0/rqcli-2.57.0-darwin-amd64.tar.gz"
      sha256 "6d1c942975dfc6edb302e01be2ca1fa15012039ab158f0ea9d67d08c503ea7d9"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.57.0/rqcli-2.57.0-linux-arm64.tar.gz"
      sha256 "294140698469281a445e7588fea77b0a266c7acba071c0b854ae675b3f6c5b80"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.57.0/rqcli-2.57.0-linux-amd64.tar.gz"
      sha256 "8f2af61ba82cc7fa9baa287021bb0ce92e5eebbf436a9d69f501ce21487ec8ae"
    end
  end

  def install
    bin.install "rqcli"
    generate_completions_from_executable(bin/"rqcli", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rqcli --version")
    assert_match "--timeout", shell_output("#{bin}/rqcli __complete runs wait --t")
  end
end
