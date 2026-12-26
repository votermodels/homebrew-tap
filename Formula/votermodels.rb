class Votermodels < Formula
  desc "Run, preview and publish Voter Models notebooks"
  homepage "https://votermodels.com"
  version "0.0.4"

  depends_on "uv"

  on_macos do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.4/votermodels-darwin-arm64.tar.gz"
      sha256 "0135243fdf690604cd6911e13c44f5b89e70ba78dfb1063a61c43e69f5b65b7f"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.4/votermodels-darwin-x64.tar.gz"
      sha256 "f64e5579ca67f105f151b45b4f8337fa6f5550871ae04396aedd99787e17411e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.4/votermodels-linux-arm64.tar.gz"
      sha256 "2ae5289e46eb25d08b567dcb76e27fa4b1cba59634c9fe1b9cb930e7ee7f700f"
    end
    on_intel do
      url "https://github.com/adriancasares/vm/releases/download/cli-v0.0.4/votermodels-linux-x64.tar.gz"
      sha256 "6d677f1d6ee08a21fad77866a4fa0bf7828f489b421cdd6715030e2e36ace3cd"
    end
  end

  def install
    bin.install "votermodels"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/votermodels --version").strip
  end
end
