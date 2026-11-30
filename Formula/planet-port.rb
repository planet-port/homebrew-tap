# homebrew 公式模板,由 release.yml 的 suite job 渲染后推送
# planet-port/homebrew-tap;dist 公式的 checksum 是套装注入前的,故模板化。
# 渲染规则:sed 注入版本号占位,envsubst 注入 REPO/TAG 与四个 SHA 占位。
# 两个禁忌:注释不能含美元符大括号(envsubst 连注释一起替换)、不能含版本
# 占位字面量(sed 全文替换),否则提交进 tap 的文件头注释失真。
# 套装归档已由 suite job 剥掉 dist 顶层目录平铺,bin.install 直接取根部。
class PlanetPort < Formula
  desc "Multi-planet ZeroTier client (cli + daemon suite)"
  homepage "https://github.com/planet-port/planet-port-desktop"
  version "0.8.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.8.0/planet-port-x86_64-apple-darwin.tar.xz"
      sha256 "f157568acc467c1d010fabc3afdb77296643756716cfab7af71463d51582eb16"
    else
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.8.0/planet-port-aarch64-apple-darwin.tar.xz"
      sha256 "9a83a77cee1d7a3e334acc3799c741fb63d9747be4bfa9ec605a4647baca1d9b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.8.0/planet-port-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f722f95aaba834959e785d0d959b1bb6bf4c2fd6d68116e2ad257cb5fa069026"
    else
      url "https://github.com/planet-port/planet-port-desktop/releases/download/planet-port/v0.8.0/planet-port-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "61cf8b9da64e3219fabee0cfc9577b3ba7bd42b2dd2217c996d1bc9c7b359b43"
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
