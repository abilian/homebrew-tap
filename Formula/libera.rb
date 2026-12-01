class Libera < Formula
  include Language::Python::Virtualenv

  desc "Abilian's desktop office suite"
  homepage "https://docs.liberasuite.eu/"
  url "https://files.pythonhosted.org/packages/40/90/25fefe0b70badf148c5ef760175a0e2659947525da4b42eee88e3bee408b/libera-0.7.3.tar.gz"
  sha256 "2b3b0370dfb61afda8513ae916b1bee84dae14c181c83bbc4941e93e230dc233"
  license "Apache-2.0"

  depends_on "python@3.13"

  on_macos do
    # The components come with it, as two packages: libera-core, the
    # converter, a binary wheel per platform, and libera-web, the editors and fonts.

    resource "libera-core" do
      url "https://files.pythonhosted.org/packages/20/5e/0411a8f6be5405037adde39578e6d0bf1d12761f91ca49efade5208d2889/libera_core-0.7.3-py3-none-macosx_14_0_arm64.whl"
      sha256 "81105f1f3dc3c2e1ad48ea9b60e16d2c97e7f756cf441700451ed402d0aadded"
    end

    resource "pyobjc-core" do
      url "https://files.pythonhosted.org/packages/36/5f/b14b6b66a38f628af7a0983728f8d7360f17b68075bcd86631872aa7bb71/pyobjc_core-13.1.tar.gz"
      sha256 "fd73c9020389c325d2045992134a8d89f8f554b46084c8ff36fe05a54bc9996e"

      patch <<~EOS
        pyobjc-core builds one test-only extension (PyObjCTest.block2) with
        -fdisable-block-signature-string, which Apple clang 16 and older reject.
        Every toolchain that runs on macOS 14 (Xcode <= 16.2) is that old, so the
        source build fails there. Nothing outside pyobjc's own test suite loads
        this extension; dropping the flag only changes how it is compiled.
        --- a/Modules/objc/test/block2.m
        +++ b/Modules/objc/test/block2.m
        @@ -1,3 +1,2 @@
         /*
        - * CFLAGS: -fdisable-block-signature-string
          */
      EOS
    end

    resource "pyobjc-framework-cocoa" do
      url "https://files.pythonhosted.org/packages/8d/f9/20f550e334092a7e762fc9a9e8214ea4750b622c08b594c20782910daa31/pyobjc_framework_cocoa-13.1.tar.gz"
      sha256 "2f373dedbfffc236ed2f6278b45ea5f053940e621a486b2e9f4d23a06b06ba22"
    end

    resource "pyobjc-framework-quartz" do
      url "https://files.pythonhosted.org/packages/76/07/8593e98a622f08b80b0d7622d1598be25ccdb506fce1bb38f5d46a2e6aec/pyobjc_framework_quartz-13.1.tar.gz"
      sha256 "08ac31f4193e8f433cadc53d4e3681cc39021c5846de75424a317e51d20885b1"
    end

    resource "pyobjc-framework-security" do
      url "https://files.pythonhosted.org/packages/66/6f/1649b7e0a80badecbe659cdb4bd5dc64716211dd359a296e4e77300a10a6/pyobjc_framework_security-13.1.tar.gz"
      sha256 "69e1eeadf65888a12e874290a1fc9d856aa61316fb12ac12586ea71e7eaa1137"
    end

    resource "pyobjc-framework-uniformtypeidentifiers" do
      url "https://files.pythonhosted.org/packages/c0/e7/bec848be91687c4beb3512b3b334448a164948db28b237719927ee63de1e/pyobjc_framework_uniformtypeidentifiers-13.1.tar.gz"
      sha256 "a2d8c9e94528dda9e6b95b1a1fd407c8ce33092b5ed7df869a634cdb82889d1a"
    end

    resource "pyobjc-framework-webkit" do
      url "https://files.pythonhosted.org/packages/53/31/d14f9ce1d181689149ecf9a642388babbe18cda0441d5b664a54384eb01e/pyobjc_framework_webkit-13.1.tar.gz"
      sha256 "39b49423b237edf81c08d419095e3c40ca90641c57a88bf00488e52687e4a1f5"
    end
  end

  on_linux do
    # pywebview's GTK backend, as for terminux. On Linux the Flatpak
    # bundle is the better install -- it brings its own GTK and WebKit --
    # and this formula is here for a machine that already lives in Homebrew.
    depends_on "gtk+3"
    depends_on "pygobject3"
    depends_on "webkitgtk"

    resource "libera-core" do
      url "https://files.pythonhosted.org/packages/bc/a6/761e674f8c88989d9adb7755e7450040dc1f948fcd90d581f7c1bca73364/libera_core-0.7.3-py3-none-manylinux_2_34_x86_64.whl"
      sha256 "8073e315dc1d83c0e8ce3572472c376dece05fd4397cdf3d165f0ad7f4fa2898"
    end
  end

  resource "bottle" do
    url "https://files.pythonhosted.org/packages/cb/b3/cf9aa592b30d1cea2de9da692a527666df4ede5d6839cbc8b9ccd395bb76/bottle-0.13.5.tar.gz"
    sha256 "1c19bde4f7a8ec51d797cc01686c2f410d7d9cba694b000a1e99d1facf9d548f"
  end

  resource "libera-web" do
    url "https://files.pythonhosted.org/packages/4f/d3/397cbb3af79585d045af3bddb22f7ae8157e6ce27966796ff19020bafe73/libera_web-0.7.3-py3-none-any.whl"
    sha256 "7d122f8da2a2fa2746511bb25293337f1ea1140db13db329f5ab281763212085"
  end

  resource "proxy-tools" do
    url "https://files.pythonhosted.org/packages/f2/cf/77d3e19b7fabd03895caca7857ef51e4c409e0ca6b37ee6e9f7daa50b642/proxy_tools-0.1.0.tar.gz"
    sha256 "ccb3751f529c047e2d8a58440d86b205303cf0fe8146f784d1cbcd94f0a28010"
  end

  resource "pywebview" do
    url "https://files.pythonhosted.org/packages/59/4a/05307135dafba67778669d194bd1a3822a7685ec9ee8a6d7e70856c1a551/pywebview-6.2.1.tar.gz"
    sha256 "71b7136752e40824655304d938efb62014218d1a90bd8e87e1cbdb1ce9c466af"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  def install
    venv = virtualenv_install_with_resources(without: %w[libera-core])
    # Binary wheels, installed as the files they are: Homebrew would
    # unpack them as source trees, and their sdists build from scratch.
    %w[libera-core].each do |name|
      r = resource(name)
      wheel = buildpath/r.downloader.basename
      cp r.cached_download, wheel
      venv.pip_install wheel
    end
  end

  test do
    assert_match "libera #{version}", shell_output("#{bin}/libera --version")
  end
end
