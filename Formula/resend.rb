class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.31.0/resend-darwin-arm64.tar.gz"
      sha256 "ed89b3ad9543c706efb227892b891169974bd96bc7f51b9c4a28babd933c8382"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.31.0/resend-darwin-x64.tar.gz"
      sha256 "3d56316d8feae2128a8444db2f9f23931cc45a0444abf7beafd2ec91bd26d0b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.31.0/resend-linux-arm64.tar.gz"
      sha256 "ecdc41b6c4f636254914ba55b9fa823f5cde9448b23a0ac77171678ac586ea5e"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.31.0/resend-linux-x64.tar.gz"
      sha256 "c9ee725e054de5d469a48c69d75d1418c1efb70145d919244c0cb220a4b10c75"
    end
  end

  def install
    bin.install "resend"

    generate_completions_from_executable(bin/"resend", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/resend --version")
  end
end
