class Votermodels < Formula
  desc "Run, preview and publish Voter Models notebooks"
  homepage "https://votermodels.com"
  version "0.0.3"

  depends_on "uv"

  on_macos do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.3/votermodels-darwin-arm64.tar.gz"
      sha256 "cf5ff7c00715bba718ba1a234acba694f71f691d504387f2f1d8aece79a00e44"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.3/votermodels-darwin-x64.tar.gz"
      sha256 "2519503593a737ae5c63a02017013d8b2f556bbdac282118a75e0ed9346f6420"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.3/votermodels-linux-arm64.tar.gz"
      sha256 "66c8da68b8ab83b9c9ecaba6e7c689ab2e0c0f552fafc8b3789579a45127b8a4"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.3/votermodels-linux-x64.tar.gz"
      sha256 "3ff6989e737956957bddc1c8dfcf5d66af4cdfc290adc34694eed809b143b1ec"
    end
  end

  def install
    bin.install "votermodels"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/votermodels --version").strip
  end
end
