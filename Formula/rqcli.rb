class Rqcli < Formula
  desc "Manage RabbitQA tests, AI generation, reports and Device Farm"
  homepage "https://rabbitqa.com"
  version "1.86.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.1/rqcli-1.86.1-darwin-arm64.tar.gz"
      sha256 "988e4d8a9f8c96898f1770cab67043e2186d0f906d58c90ebc18433ee5641621"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.1/rqcli-1.86.1-darwin-amd64.tar.gz"
      sha256 "24c69b7f7d28509cff3ec37ed815eb7421017e739d81d8457f90eb7f42d31805"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.1/rqcli-1.86.1-linux-arm64.tar.gz"
      sha256 "8d3830cceac08aa3af30e1b9c8a07e72a76fbc4ea45f414eaa18002a88dd3637"
    end
    on_intel do
      url "https://downloads.rabbitqa.com/rqcli/releases/1.86.1/rqcli-1.86.1-linux-amd64.tar.gz"
      sha256 "912b3db10e052f1871087e70e65f087db6bac23b39e7c5e660dda63c7a57121d"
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
