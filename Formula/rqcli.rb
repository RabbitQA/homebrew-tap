class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "1.86.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.2/rqcli-1.86.2-darwin-arm64.tar.gz"
      sha256 "b6add263015b0899dc1aa76eab07936e4f74bf7a4d6d3370ddead7107fab9575"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.2/rqcli-1.86.2-darwin-amd64.tar.gz"
      sha256 "c20c090994dee2bd9b629f5b68b24682108481bafea3b21f44ee5c074fbe6f3d"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.2/rqcli-1.86.2-linux-arm64.tar.gz"
      sha256 "85189c5bbef9f15a73f82d1cc32693525aa4f4f1cd1e6efdc1e696977e39ebd4"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.2/rqcli-1.86.2-linux-amd64.tar.gz"
      sha256 "f1d7a48bce8d6035739b5a9d6d45452116306f51aa93ca6e13ea31800a358bbd"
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
