class Votermodels < Formula
  desc "Run, preview and publish Voter Models notebooks"
  homepage "https://votermodels.com"
  version "0.0.2"

  depends_on "uv"

  on_macos do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.2/votermodels-darwin-arm64.tar.gz"
      sha256 "53428acd0ba9c3b182c5b8e1d28a8cc527a5ce328954420a26144d49bf35915d"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.2/votermodels-darwin-x64.tar.gz"
      sha256 "495e5786cc00f088435f598f1dbf5e5bc027508c777ca32ba5a5cfbce084df5d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.2/votermodels-linux-arm64.tar.gz"
      sha256 "ff80a9828cb022552826d2f2e9c66ad7692c5579be6dbcc29a0b43a8cdf74fef"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.2/votermodels-linux-x64.tar.gz"
      sha256 "013e6495a1387c1677d1b890beca059f0e8a138557d9b227c73b0616f57592b6"
    end
  end

  def install
    bin.install "votermodels"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/votermodels --version").strip
  end
end
