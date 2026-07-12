cask "foundry" do
  version "1.0.0"
  sha256 "8379ecc30977c9263a43e27bb95137854df44f60a3e31ee487d5eb3b35d35dff"

  url "https://github.com/fintermxyz/foundry-releases/releases/download/v#{version}/Foundry-#{version}-arm64.zip"
  name "Foundry"
  desc "Fully GPU-accelerated video editor (Metal + VideoToolbox, local Whisper subtitles)"
  homepage "https://github.com/fintermxyz/foundry"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Foundry.app"

  zap trash: [
    "~/Library/Application Support/Foundry",
  ]
end
