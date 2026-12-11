# homebrew 公式模板,由 release.yml 的 suite job 渲染后推送
# planet-port/homebrew-tap;dist 公式的 checksum 是套装注入前的,故模板化。
# 渲染规则:sed 注入版本号占位,envsubst 注入 REPO/TAG 与四个 SHA 占位。
# 两个禁忌:注释不能含美元符大括号(envsubst 连注释一起替换)、不能含版本
# 占位字面量(sed 全文替换),否则提交进 tap 的文件头注释失真。
# 套装归档已由 suite job 剥掉 dist 顶层目录平铺,bin.install 直接取根部。
class PlanetPort < Formula
  desc "Multi-planet ZeroTier client (cli + daemon suite)"
  homepage "https://github.com/planet-port/planet-port-desktop"
  version "0.9.2"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-x86_64-apple-darwin.tar.xz"
      sha256 "18d721a74ccfb465d22fa95e5ecca20c2b9b99f68df8f71e851d6c50270e31e9"
    else
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-aarch64-apple-darwin.tar.xz"
      sha256 "a07a736c89d54d52acbf132a7e3edb16a4edb3278715fbbd0692c1be9bc19c3a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a41c97edf5136b985157bd0d17b21e52a341b00b2587e5af884b63d483deeefa"
    else
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c966968c3cc6afb5bff5ba9b521d46c6e8de42adc4f6f09d5213c7d508e9e25f"
    end
  end

  def install
    bin.install "planet-port", "planet-portd"
  end

  def caveats
    <<~EOS
      首次使用：sudo planet-port install（安装 daemon 服务与 PATH 入口）
    EOS
  end
end
