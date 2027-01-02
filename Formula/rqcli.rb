class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "2.59.19"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.59.19/rqcli-2.59.19-darwin-arm64.tar.gz"
      sha256 "4e0aa7120dac0e27caa808b1492379ab83c4260658bb111519ae61446ec0132b"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.59.19/rqcli-2.59.19-darwin-amd64.tar.gz"
      sha256 "a3d58307c3d635b44dd1b791741b23e3bf881387b6940469a9153bac04cfbc20"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.59.19/rqcli-2.59.19-linux-arm64.tar.gz"
      sha256 "840fe93c1a849f6bc4206d734bf639e5ae0960a07f81a6460b66ac77070c7dab"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/2.59.19/rqcli-2.59.19-linux-amd64.tar.gz"
      sha256 "985600e609ac17a99ba36a9c4461abb4a3e14936bf1d77f166f094e303827342"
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
