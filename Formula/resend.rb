class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.32.0/resend-darwin-arm64.tar.gz"
      sha256 "29bef0a8f7ed3898f27607e301f958cac3302e090d73548fcfff1edc8af883ad"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.32.0/resend-darwin-x64.tar.gz"
      sha256 "18e5427e58f7d40af15da005e5fa2237a53562feae5296405e7600c6a165892d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.32.0/resend-linux-arm64.tar.gz"
      sha256 "bd3ff5b0c6e084aaa3bfe69a84b28ccbca4944f242874244ab38dc8ec8c01d41"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.32.0/resend-linux-x64.tar.gz"
      sha256 "935bc83a1dc88b5e0cd7c6426dfdfc5699fb8cde053f2a108baf932b389e598b"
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
