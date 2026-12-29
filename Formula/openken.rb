class Openken < Formula
  desc "Read, cite, and discuss OpenKen research papers from a terminal or AI agent"
  homepage "https://openken.org"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/variadic-sh/openken/releases/download/v0.1.0/openken-darwin-arm64.tar.gz"
      sha256 "f0393aa696bc70235646230741364006d0e0c17aa295b36582bf3b75523afdc9"
    end
    on_intel do
      url "https://github.com/variadic-sh/openken/releases/download/v0.1.0/openken-darwin-x64.tar.gz"
      sha256 "163d051b5b458ffabec1bed6438596e4aa66e52f326e5d8b38497cc43ec2f1c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/variadic-sh/openken/releases/download/v0.1.0/openken-linux-arm64.tar.gz"
      sha256 "d34ce9dbb509c61978fbe950d84031ba967764b331c2d0ec9e5a0dfcdbc0a48f"
    end
    on_intel do
      url "https://github.com/variadic-sh/openken/releases/download/v0.1.0/openken-linux-x64.tar.gz"
      sha256 "e85d07c2c20d6dc98da77a1e74341208c04ece9a59176a13fb885d78dd38307e"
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
