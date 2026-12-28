class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.36.0/resend-darwin-arm64.tar.gz"
      sha256 "32b3ec5f96de252f3269299cf4e8cd2140f685ff21ab58e28ec24ecad6fcfd73"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.36.0/resend-darwin-x64.tar.gz"
      sha256 "f26eceecd754289802be0a3d9647d20d877545fde0d1edac0339dbc03302bb93"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.36.0/resend-linux-arm64.tar.gz"
      sha256 "6c05df4d04022068384ace276314fa86798442f64d516135b46eb3b256ebe03d"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.36.0/resend-linux-x64.tar.gz"
      sha256 "02a43ac7bf6d8cda2d99be67276112a8ea0fce9a145b41c81a6ee50b46d40b5d"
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
