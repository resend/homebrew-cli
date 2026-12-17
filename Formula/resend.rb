class Resend < Formula
  desc "Command-line interface for Resend"
  homepage "https://resend.com/cli"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.33.0/resend-darwin-arm64.tar.gz"
      sha256 "642ec6b8e222a5d38395d040d102ab5e66e64c4c22d54b85becb119de3fe9b2b"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.33.0/resend-darwin-x64.tar.gz"
      sha256 "9f71404d5ac4c06faf38affb456aeaad110abb2fe075a1dfd0f7cb61df24a557"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/resend/resend-cli/releases/download/v2.33.0/resend-linux-arm64.tar.gz"
      sha256 "a357ef89346e15a05ae150b40a5baa38c7f489ec9d9dc281eaf685d63160abdd"
    else
      url "https://github.com/resend/resend-cli/releases/download/v2.33.0/resend-linux-x64.tar.gz"
      sha256 "cdd74a236e5c84529f90d451c58273f985b056c808c45238bb7f2f03aea87978"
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
