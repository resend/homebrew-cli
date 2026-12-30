class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.37.0/resend-darwin-arm64.tar.gz"
      sha256 "90d79efbf897ad5b514d32a9d8ba602aaa70e139c1f4e3ed3683768c1ac34475"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.37.0/resend-darwin-x64.tar.gz"
      sha256 "7a54cd381841a8952570fc4ed318651b9a6433540ea1b653c645d8073ae1b560"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.37.0/resend-linux-arm64.tar.gz"
      sha256 "11b17e2ca37df2c42a11469cdab15ed4715693e9025f2d3c7ab4cc1e24a9459b"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.37.0/resend-linux-x64.tar.gz"
      sha256 "c6e7fee961516fb2b5a0a6039b385114da81ead06183f60116abf2ad9fc0a46d"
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
