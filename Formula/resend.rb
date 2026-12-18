class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.34.0/resend-darwin-arm64.tar.gz"
      sha256 "84d9b7f161ffb2b3fddcac37a36ef8f13101486e263bd96a4d207e7dc4900cd4"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.34.0/resend-darwin-x64.tar.gz"
      sha256 "e816bbb21fe23df0d462338f0594bb170de79a3b811b9af215be1b0ba9056ddb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.34.0/resend-linux-arm64.tar.gz"
      sha256 "3f052768a8e61c37dce80a9c12daef6c4be08544c2bbd6e070de94a723575999"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.34.0/resend-linux-x64.tar.gz"
      sha256 "c18d0f38a1f128f2d142a23dc15ca51734781c2475749892ab7068587ea90ad7"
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
