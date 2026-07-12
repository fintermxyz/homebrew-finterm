cask "mirror" do
  version "1.0.0"
  sha256 "56cc94618d2b79da8c416d0b977cadc4a42e5b29d73aa471e61f721b23707582"

  url "https://github.com/fintermxyz/mirror/releases/download/v#{version}/mirror-#{version}.zip"
  name "mirror"
  desc "Screen recorder with keypress overlay"
  homepage "https://github.com/fintermxyz/mirror"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "mirror.app"

  caveats <<~EOS
    mirror is self-signed, not notarized. If macOS blocks the first launch,
    either right-click the app and choose Open, or install with:
      brew install --cask --no-quarantine mirror
    The app will ask for Screen Recording permission on first use.
  EOS
end
