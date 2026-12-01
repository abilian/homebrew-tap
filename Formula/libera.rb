class Libera < Formula
  include Language::Python::Virtualenv

  desc "Abilian's desktop office suite"
  homepage "https://docs.liberasuite.eu/"
  url "https://files.pythonhosted.org/packages/96/ad/c16d4f905c89b11614b526bbf5e04fd7b5f966fcb23b77731fde85e9e2c2/libera-0.7.4.tar.gz"
  sha256 "c646c1004f905c2b7882a4f5a41c2a964c2c6f140b84ae12a564597e12bc9da6"
  license "Apache-2.0"

  depends_on "python@3.13"

  on_macos do
    # The components come with it, as two packages: libera-core, the
    # converter, a binary wheel per platform, and libera-web, the editors and fonts.

    resource "libera-core" do
      url "https://files.pythonhosted.org/packages/af/01/55c0666695dc94275e0a08de660c1436968c08e2bf46c90d8ac904c1c9c8/libera_core-0.7.4-py3-none-macosx_14_0_arm64.whl"
      sha256 "9824c938763520a02669509f7fb87731fd15b4505e3d0cadee3c5256958c8c58"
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
      url "https://files.pythonhosted.org/packages/32/5f/30f82b13aed1096a9a6596c5b611d4d7f1adfc9423277e98c9177979574a/libera_core-0.7.4-py3-none-manylinux_2_34_x86_64.whl"
      sha256 "41713afcb23d8da1914c07dd37ad76ac16f1df11707e70c555f29369b967cb81"
    end
  end

  resource "bottle" do
    url "https://files.pythonhosted.org/packages/cb/b3/cf9aa592b30d1cea2de9da692a527666df4ede5d6839cbc8b9ccd395bb76/bottle-0.13.5.tar.gz"
    sha256 "1c19bde4f7a8ec51d797cc01686c2f410d7d9cba694b000a1e99d1facf9d548f"
  end

  resource "libera-web" do
    url "https://files.pythonhosted.org/packages/af/95/0678b6323588ffcf2286d007173a3efb73cb659fc8f5fc88d39342240282/libera_web-0.7.4-py3-none-any.whl"
    sha256 "490f76b2e7cff51c6ad0f162bed60deabfd778c52a76d5ff52838dd4385694c5"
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

  def caveats
    <<~EOS
      To put Libera Suite among your applications (Libera.app in
      ~/Applications on macOS, a launcher entry on Linux), run:
        libera --launcher-install
      Run it again if the application stops opening after an upgrade.
    EOS
  end

  test do
    assert_match "libera #{version}", shell_output("#{bin}/libera --version")
  end
end
