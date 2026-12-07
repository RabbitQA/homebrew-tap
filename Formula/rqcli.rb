class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "1.129.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.129.3/rqcli-1.129.3-darwin-arm64.tar.gz"
      sha256 "027f7f548e66c05fc60e817ba26fa60c4830552ef8d46d2fe6248a21ae471866"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.129.3/rqcli-1.129.3-darwin-amd64.tar.gz"
      sha256 "2c12dc1658f86a81afc89206354d1b8a3f0bba616fb581a506150af18c1d25c9"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.129.3/rqcli-1.129.3-linux-arm64.tar.gz"
      sha256 "92ecd2d9f7f480c44172f69c87134c142b1e2594e34282e81383971f3d1c4ecc"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.129.3/rqcli-1.129.3-linux-amd64.tar.gz"
      sha256 "29e782c8cc06987ecf321abafa764bb5e9eb48424b0d65556aabe6ac439df42c"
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
