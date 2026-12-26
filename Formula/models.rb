class Models < Formula
  desc "Run, preview and publish Voter Models notebooks"
  homepage "https://votermodels.com"
  version "0.0.1"

  depends_on "uv"

  on_macos do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.1/models-darwin-arm64.tar.gz"
      sha256 "02bbaacaf99e6a0a7aa9a548f506de4f5cb34158bbce3231333bc541b5f51a3b"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.1/models-darwin-x64.tar.gz"
      sha256 "048a44dcfaed5318381237f2024f2451d828ee3cdce0fec4759da823ff01ef9c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.1/models-linux-arm64.tar.gz"
      sha256 "5441a7e7e96bff607218c9aee434ae13cf28961cb4312b711914bad3e89a8992"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.1/models-linux-x64.tar.gz"
      sha256 "c994bcb1bcac5123391a64600389b1312103b1dae6b5ce9fe8d04b67c5422e7a"
    end
  end

  def install
    bin.install "models"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/models --version").strip
  end
end
