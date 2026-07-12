class Coder < Formula
  desc "Terminal AI coding agent for any local or cloud model (LM Studio, Ollama, Anthropic, OpenAI)"
  homepage "https://github.com/fintermxyz/coder"
  url "https://github.com/fintermxyz/coder/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "71952afe7b91e431e90575d3c67962aa8fb2d46ecc03213830e536e97f0b5da7"
  license "ISC"

  depends_on "node"

  def install
    # coder's runtime is pure Node. Skip Playwright's browser download — the
    # optional `browse` tool uses a system Chromium via CHROMIUM_PATH.
    ENV["PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD"] = "1"
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  def caveats
    <<~EOS
      Start coder in any project directory:
        coder

      It talks to any provider. For a fully local setup, point it at LM Studio
      or Ollama, e.g. create ~/.ai-shell.json:
        { "provider": "lmstudio", "model": "<your-model-id>" }

      A desktop GUI and local web UI are also in the repo:
        npm run gui   (Electron)   ·   npm run web   (browser)
    EOS
  end

  test do
    assert_path_exists bin/"coder"
  end
end
