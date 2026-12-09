class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "1.146.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.146.3/rqcli-1.146.3-darwin-arm64.tar.gz"
      sha256 "8a4854a5772d6a11c0b45af6399c0be771cce65e2ae69109a139903646634758"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.146.3/rqcli-1.146.3-darwin-amd64.tar.gz"
      sha256 "aff2a79300df4ec4af4e96dcf19b01aa3cbd9da8a03466ed84ef3f98dc7d65a2"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.146.3/rqcli-1.146.3-linux-arm64.tar.gz"
      sha256 "5dfff774f7d35758a281e5cf963b80cf643fb9d5108376cde737a1bd101ef309"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.146.3/rqcli-1.146.3-linux-amd64.tar.gz"
      sha256 "4cd1eeb9933767393767c21bae91d0f18c2b09ce1c5c0f49089d6f1b48b35c81"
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
