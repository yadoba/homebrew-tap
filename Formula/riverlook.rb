class Riverlook < Formula
  desc "Fast, lightweight desktop photo viewer and 3D spatial gallery in pure Rust"
  homepage "https://riverlook.yadoba.com"
  version "1.0.0"
  license "LGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/yadoba/riverlook/releases/download/v1.0.0/RiverLook-v1.0.0-macOS-arm64.tar.gz"
      sha256 "00121259a9b493fdf546382c34a84ada69405a7ff4693d4a5dc14912caeedeaa"
      depends_on "libheif"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/yadoba/riverlook/releases/download/v1.0.0/RiverLook-v1.0.0-Linux-x86_64.tar.gz"
      sha256 "a456988c1017d7775f0f6d8e23a8368cc4eb4c5cc25df8270ee0c67ab8195277"
    end
  end

  def install
    bin.install "riverlook"
    bin.install "riverlook-setup" if File.exist?("riverlook-setup")
    lib.install "libriverlook_thumb.dylib" if File.exist?("libriverlook_thumb.dylib")
    lib.install "libriverlook_thumb.so" if File.exist?("libriverlook_thumb.so")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
    doc.install "THIRD_PARTY_LICENSES.txt" if File.exist?("THIRD_PARTY_LICENSES.txt")
  end

  test do
    assert_predicate bin/"riverlook", :exist?
  end
end
