class Openken < Formula
  desc "Read, cite, and discuss OpenKen research papers from a terminal or AI agent"
  homepage "https://openken.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/variadic-sh/openken/releases/download/v0.2.0/openken-darwin-arm64.tar.gz"
      sha256 "a03fb3c3808fda47c7cc76e6ae23a154a8c262b37097d8d75fc1e277b599d463"
    end
    on_intel do
      url "https://github.com/variadic-sh/openken/releases/download/v0.2.0/openken-darwin-x64.tar.gz"
      sha256 "a16e2630e568cbebabca71e4673afec14a6f85ee3319ef4ca26fc1870f61a976"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/variadic-sh/openken/releases/download/v0.2.0/openken-linux-arm64.tar.gz"
      sha256 "5ce68297852195190e6826fff9043016e88ca15642b647228ec96e19aae91c43"
    end
    on_intel do
      url "https://github.com/variadic-sh/openken/releases/download/v0.2.0/openken-linux-x64.tar.gz"
      sha256 "93df5e22c077ed71d0522800061d54c91bf01ffb3d66a7391fe1cc0d5364d86e"
    end
  end

  def install
    bin.install "openken"
    prefix.install "LICENSES.txt"
  end

  test do
    assert_match "openken #{version}", shell_output("#{bin}/openken --version")
    assert_match "#{HOMEBREW_PREFIX}/bin/openken", shell_output("#{bin}/openken config")
  end
end
