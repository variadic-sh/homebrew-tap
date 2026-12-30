class Moot < Formula
  desc "Read, cite, and discuss Moot research papers from a terminal or AI agent"
  homepage "https://moot.phd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/variadic-sh/moot/releases/download/v0.3.0/moot-darwin-arm64.tar.gz"
      sha256 "92e5c099f22b1b74fa6b12893c28fd5ab01de8367a97c5edbb1afcc42b5b0478"
    end
    on_intel do
      url "https://github.com/variadic-sh/moot/releases/download/v0.3.0/moot-darwin-x64.tar.gz"
      sha256 "ce2ce1cc05e4c8253003e02b21e5119043d17787a273ed4204365b5ba0ad97e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/variadic-sh/moot/releases/download/v0.3.0/moot-linux-arm64.tar.gz"
      sha256 "a3431b20c8c467e64181273214808e27b827819daf9b6e3fc163e5da5ade2abb"
    end
    on_intel do
      url "https://github.com/variadic-sh/moot/releases/download/v0.3.0/moot-linux-x64.tar.gz"
      sha256 "9e9c60d4e830fd61f66afa1c99b40f71668bd654b8263c248204e3258dbb694a"
    end
  end

  def install
    bin.install "moot"
    prefix.install "LICENSES.txt"
  end

  test do
    assert_match "moot #{version}", shell_output("#{bin}/moot --version")
    assert_match "#{HOMEBREW_PREFIX}/bin/moot", shell_output("#{bin}/moot config")
  end
end
