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
      sha256 "3eff9bad75eb9a2b32ec00f61132d2ca17c4cc05d64b459cd462d8ad4a090838"
    else
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-aarch64-apple-darwin.tar.xz"
      sha256 "98857cbb673722e5f7324d3915fd273cdd1536ac3a41447cdadc1527ec438e3c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "633e8524491bc9c89e13a061a25883656c93c1630bf18ad2fd04f69ee122f7de"
    else
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.9.2/planet-port-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "19d863632afff72dada705c14ef6b731e714118ca1f75a96496485c191a3c0ca"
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
