class Rrover < Formula
  desc "Terminal UI client for Redis"
  homepage "https://github.com/danik-tro/redis-rover"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danik-tro/redis-rover/releases/download/v0.1.1/rrover-v0.1.1-macos-arm64.tar.gz"
      sha256 "9e61af0d79d0e5a4916aad813368d715d2896c15faf9b826c928dc02bbf5f512"
    end
    on_intel do
      url "https://github.com/danik-tro/redis-rover/releases/download/v0.1.1/rrover-v0.1.1-macos-x86_64.tar.gz"
      sha256 "9db46d0162ec1f9080293648c0d2f4502f2dd33e2d9bd1d55b5712627421d075"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danik-tro/redis-rover/releases/download/v0.1.1/rrover-v0.1.1-linux-arm64-musl.tar.gz"
      sha256 "78432b3830e8ac403f90f9d8f5411b44c0cd193e4691b50860c20613cf13b08a"
    end
    on_intel do
      url "https://github.com/danik-tro/redis-rover/releases/download/v0.1.1/rrover-v0.1.1-linux-x86_64-musl.tar.gz"
      sha256 "ee96b1e7dad989a631fe9700881365e09bd58e4d8c9be4f4f8f99ae27f933691"
    end
  end

  def install
    bin.install "rrover"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rrover --version")
  end
end
