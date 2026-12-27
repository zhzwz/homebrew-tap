class Workbench < Formula
  LIVECHECK_URL = "https://workbench-cli.oss-cn-hangzhou.aliyuncs.com/latest/VERSION".freeze

  desc "Alibaba Cloud CLI for managing and connecting to ECS instances"
  homepage "https://www.alibabacloud.com/help/en/ecs/user-guide/connect-to-an-instance-by-using-workbench-cli"
  version "1.0.6"

  livecheck do
    url LIVECHECK_URL
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  on_macos do
    on_arm do
      url "https://workbench-cli.oss-cn-hangzhou.aliyuncs.com/releases/v1.0.6/workbench-darwin-arm64.tar.gz"
      sha256 "34f234beacef72c727a40fc206ad6b20939e3b41db37ea8aef3095dadfd738f8"
    end
    on_intel do
      url "https://workbench-cli.oss-cn-hangzhou.aliyuncs.com/releases/v1.0.6/workbench-darwin-amd64.tar.gz"
      sha256 "0646036d89bf7e244c9d3efae4c5452b9656239276651d911c1f2baf49d39f7a"
    end
  end

  on_linux do
    on_arm do
      url "https://workbench-cli.oss-cn-hangzhou.aliyuncs.com/releases/v1.0.6/workbench-linux-arm64.tar.gz"
      sha256 "e0c8dd0cbf41df33610d72472175ca3a24a269226b71c494dc1920c258d4250c"
    end
    on_intel do
      url "https://workbench-cli.oss-cn-hangzhou.aliyuncs.com/releases/v1.0.6/workbench-linux-amd64.tar.gz"
      sha256 "211e63f9c29e7183b77c35f8ebbefdf2074cc2da3e71e073b24ae0ad0ee8339a"
    end
  end

  def install
    bin.install "workbench"
    generate_completions_from_executable(bin/"workbench", "completion")
  end

  test do
    assert_match "workbench v#{version}", shell_output("#{bin}/workbench version")
  end
end
