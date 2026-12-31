class Moot < Formula
  desc "Read, cite, and discuss Moot research papers from a terminal or AI agent"
  homepage "https://moot.phd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/variadic-sh/moot/releases/download/v0.4.0/moot-darwin-arm64.tar.gz"
      sha256 "aa7317f22e33fbc4e9bed77b49cc5bed3b6a3f1530a645e1e7bba42053f35ab4"
    end
    on_intel do
      url "https://github.com/variadic-sh/moot/releases/download/v0.4.0/moot-darwin-x64.tar.gz"
      sha256 "ec139624f3e03e120a8ecf0b5942f794217aa3ea652482e290c12fe9d344a495"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/variadic-sh/moot/releases/download/v0.4.0/moot-linux-arm64.tar.gz"
      sha256 "e4b34074f4ebdd58e3620ae6d8ebd5effd2a35d01dc9db6d5293eb491f330192"
    end
    on_intel do
      url "https://github.com/variadic-sh/moot/releases/download/v0.4.0/moot-linux-x64.tar.gz"
      sha256 "04b313078a51edfb9c146671a0400511a0dc6229e5e5a777959e87965c40b0f9"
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
