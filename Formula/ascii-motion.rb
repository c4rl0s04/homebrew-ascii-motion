class AsciiMotion < Formula
  include Language::Python::Virtualenv

  desc "Video-to-ASCII playback for modern ANSI terminals"
  homepage "https://github.com/c4rl0s04/ascii-motion"
  url "https://github.com/c4rl0s04/ascii-motion/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d17490620f0b2ffd33c4cb3d67a96174b4834c6de2ad2b8d517c2b8eb755aa9e"
  license "MIT"
  head "https://github.com/c4rl0s04/ascii-motion.git", branch: "master"

  depends_on arch: :arm64
  depends_on "python@3.13"

  resource "numpy" do
    url "https://files.pythonhosted.org/packages/da/b4/f805ab79293c728b9a99438775ce51885fd4f31b76178767cfc718701a39/numpy-2.4.2-cp313-cp313-macosx_14_0_arm64.whl"
    sha256 "8e4549f8a3c6d13d55041925e912bfd834285ef1dd64d6bc7d542583355e2e98"
  end

  resource "opencv-python" do
    url "https://files.pythonhosted.org/packages/fc/6f/5a28fef4c4a382be06afe3938c64cc168223016fa520c5abaf37e8862aa5/opencv_python-4.13.0.92-cp37-abi3-macosx_13_0_arm64.whl"
    sha256 "caf60c071ec391ba51ed00a4a920f996d0b64e3e46068aac1f646b5de0326a19"
  end

  def install
    virtualenv_create(libexec, "python3.13")

    resources.each do |resource|
      wheel = buildpath/File.basename(resource.url)
      cp resource.cached_download, wheel
      system libexec/"bin/python", "-m", "pip", "install", "--no-deps", wheel
    end

    system libexec/"bin/python", "-m", "pip", "install", "--no-deps", "--no-build-isolation", "."
    bin.install_symlink libexec/"bin/ascii-motion"
  end

  test do
    assert_match "usage: ascii-motion", shell_output("#{bin}/ascii-motion --help")
    system "#{bin}/ascii-motion", "--help"
  end
end
