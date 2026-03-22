class OpenaiCli < Formula
  desc "Fast, minimal OpenAI command-line client written in Rust"
  homepage "https://github.com/Skyline-9/openai-cli"
  version "0.3.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Skyline-9/openai-cli/releases/download/Release/openai-darwin-arm64"
    sha256 "fe042bfd073f12d796f0b17946165a7a6f7245a5556e3f011ab200fd7fa1d2c7"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Skyline-9/openai-cli/releases/download/Release/openai-linux-amd64"
    sha256 "c63d089dc115b912f28a05710faf902db7379a06baedb7f231127e11d2c6d0ea"
  end
  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "openai-darwin-arm64" => "openai"
    elsif OS.linux? && Hardware::CPU.intel?
      bin.install "openai-linux-amd64" => "openai"
    end
  end
  test do
    assert_match "openai-cli", shell_output("#{bin}/openai --version")
  end
end
