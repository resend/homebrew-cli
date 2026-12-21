class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.34.1/resend-darwin-arm64.tar.gz"
      sha256 "e26a2a7719a10fec9a903f257743b7e8e321c1fd1ff43a66521afb203c924aa9"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.34.1/resend-darwin-x64.tar.gz"
      sha256 "5abc69936b2d71770cb7e1135156d91661a6a8c132ab4f807b9021acfc57d3fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.34.1/resend-linux-arm64.tar.gz"
      sha256 "b403fa5af0139591a43b503c2eff9c4bad4aa1c858e0cde3ac992befff490584"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.34.1/resend-linux-x64.tar.gz"
      sha256 "07a2e6738e58d22ad3344858cc30165fdea3768ecdb21334041d2932efe206df"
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
