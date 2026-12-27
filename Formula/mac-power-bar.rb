# frozen_string_literal: true

# Homebrew only finds this once it is copied to the "homebrew-tap" repo.
class MacPowerBar < Formula
  desc "Menu bar app showing live charger, battery and Mac power use"
  homepage "https://github.com/mcavoyconor/Mac-Power-Bar"
  url "https://github.com/mcavoyconor/Mac-Power-Bar.git", tag: "v1.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    system "./build.sh", "bundle", buildpath/"bundle", *std_swift_args
    prefix.install "bundle/Power Bar.app"
  end

  def caveats
    <<~EOS
      To add Power Bar to Applications, or update it there after an upgrade,
      quit it if it is running, then run:
        rm -rf "/Applications/Power Bar.app"
        cp -R "#{opt_prefix}/Power Bar.app" /Applications/
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"Power Bar.app"
  end
end
