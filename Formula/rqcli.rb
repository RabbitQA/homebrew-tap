class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "1.85.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.85.3/rqcli-1.85.3-darwin-arm64.tar.gz"
      sha256 "27519abdf5ed2e5962f112f7beff85ec3115b58ed8ce5994c08fab1638b47988"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.85.3/rqcli-1.85.3-darwin-amd64.tar.gz"
      sha256 "e37c795470c378e4fbd2126f61629ea5020d4984e6310922e4e454b0fae5d930"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.85.3/rqcli-1.85.3-linux-arm64.tar.gz"
      sha256 "e7550519b3a49f299870ee15919366f79ca3cbae1c5983002eed6350309c8f6c"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.85.3/rqcli-1.85.3-linux-amd64.tar.gz"
      sha256 "49c0ac678a135db787d4190ba1c8eadabc1844ba88821209505b62562ab3217f"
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
