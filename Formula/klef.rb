class Klef < Formula
  desc "Local-first vault for API keys, backed by the OS keychain"
  homepage "https://github.com/slewinus/klef"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/slewinus/klef/releases/download/v#{version}/klef-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2d8faf1bc4a9f10ac880c065fb4431dbce339e38d927b7ac7c4e83501aa08bd4"
    else
      url "https://github.com/slewinus/klef/releases/download/v#{version}/klef-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ed7bdedac38446ff89df2f11fececcf66a6bc190cfdc6b36375ff7656350afa4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/slewinus/klef/releases/download/v#{version}/klef-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79a1350e0a08e39809dfafb87083c29b0fd3a01a40f688409e943be1a2a8773f"
    else
      url "https://github.com/slewinus/klef/releases/download/v#{version}/klef-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59efa042239b2aebb6c3c34006d69440a78332ba48980bdad55f5a407eab7126"
    end
  end

  def install
    bin.install "klef"
    # Generate and install shell completions while we have a runnable binary.
    generate_completions_from_executable(bin/"klef", "completions")
  end

  test do
    assert_match "klef", shell_output("#{bin}/klef --version")
    assert_match "Local-first vault", shell_output("#{bin}/klef --help")
  end
end
