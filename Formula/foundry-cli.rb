class FoundryCli < Formula
  desc "CLI for Foundry: Metal compositing, ProRes/VideoToolbox, local Whisper"
  homepage "https://github.com/fintermxyz/foundry"
  url "https://github.com/fintermxyz/foundry-releases/releases/download/v1.0.0/foundry-cli-1.0.0-arm64.zip"
  version "1.0.0"
  sha256 "1a46321bd5f688c254ee43d43a94c223a75956e077f3865a96f2b83991ca7954"

  depends_on arch: :arm64
  depends_on :macos

  def install
    # The whisper Metal shader bundle must sit next to the binary
    # (SPM Bundle.module resolution), so keep both in libexec.
    libexec.install "foundry", "whisper_whisper.bundle"
    bin.write_exec_script libexec/"foundry"
  end

  test do
    assert_match "Foundry", shell_output("#{bin}/foundry --help")
  end
end
