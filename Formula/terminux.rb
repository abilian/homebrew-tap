class Terminux < Formula
  include Language::Python::Virtualenv

  desc "Cross-platform desktop terminal with workspaces and tabs"
  homepage "https://pypi.org/project/terminux/"
  url "https://files.pythonhosted.org/packages/32/18/1986056544d00fd265b25a8d716031de990b57b3568e3ae6a04050b9b138/terminux-0.11.0.tar.gz"
  sha256 "cfc08cb4bb574bc8cfe22d650eb3b2e2d899e3590b59f53f92c1199506422fbb"

  depends_on "python@3.13"

  on_macos do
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
    # pywebview's GTK backend. The GObject/cairo bindings come from
    # Homebrew (pygobject3 pulls py3cairo + gobject-introspection); pip-building
    # them is impractical (meson toolchain under Homebrew's --no-binary). The
    # --system-site-packages virtualenv imports them; GTK 3 + WebKit2GTK supply
    # the runtime typelibs.
    depends_on "gtk+3"
    depends_on "pygobject3"
    depends_on "webkitgtk"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a1/98/7e457a3b014976887a050561955c0b76e1e7e2d6e27b78ecef2ef80518f2/anyio-4.16.0.tar.gz"
    sha256 "59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb"
  end

  resource "bottle" do
    url "https://files.pythonhosted.org/packages/cb/b3/cf9aa592b30d1cea2de9da692a527666df4ede5d6839cbc8b9ccd395bb76/bottle-0.13.5.tar.gz"
    sha256 "1c19bde4f7a8ec51d797cc01686c2f410d7d9cba694b000a1e99d1facf9d548f"
  end

  resource "click" do
    url "https://files.pythonhosted.org/packages/45/37/edbf1b0707709013c0cf2e8317e03d97ed29bf4cac709fe328904ae92a38/click-8.5.1.tar.gz"
    sha256 "9bbfada76703fd1d784b83eea012e3e8c6a001a876543ef104fa56aaaeb072b4"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f5/08/8eea9d4b8302028f3abb2c0813953f7aec26d33b7a8960ed760e65ff29fa/idna-3.20.tar.gz"
    sha256 "a7db850025b95ded1eae8a46181a1a6c56c92c96f0e2b005d9ff8dc0210cab44"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/d6/96/549558270586699a271a18b1111482dc3fc39baa0ef61d183e230d2c961d/platformdirs-4.14.9.tar.gz"
    sha256 "c6b188e03ffd4dfe1bf8c4bcb47cd94711af244a9852dbff60297bd753684d5d"
  end

  resource "proxy-tools" do
    url "https://files.pythonhosted.org/packages/f2/cf/77d3e19b7fabd03895caca7857ef51e4c409e0ca6b37ee6e9f7daa50b642/proxy_tools-0.1.0.tar.gz"
    sha256 "ccb3751f529c047e2d8a58440d86b205303cf0fe8146f784d1cbcd94f0a28010"
  end

  resource "ptyprocess" do
    url "https://files.pythonhosted.org/packages/20/e5/16ff212c1e452235a90aeb09066144d0c5a6a8c0834397e03f5224495c4e/ptyprocess-0.7.0.tar.gz"
    sha256 "5c5d0a3b48ceee0b48485e0c26037c0acd7d29765ca3fbb5cb3831d347423220"
  end

  resource "pywebview" do
    url "https://files.pythonhosted.org/packages/59/4a/05307135dafba67778669d194bd1a3822a7685ec9ee8a6d7e70856c1a551/pywebview-6.2.1.tar.gz"
    sha256 "71b7136752e40824655304d938efb62014218d1a90bd8e87e1cbdb1ce9c466af"
  end

  resource "starlette" do
    url "https://files.pythonhosted.org/packages/48/bb/3d8757f21e9a53d9035c9eb039a777047139a16bfdbedfc7a58241c3d914/starlette-1.10.0.tar.gz"
    sha256 "b8399098d4c1e3522734f7235dc79b1fc967f96cf139c81e0fa30479e0685f9b"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "uvicorn" do
    url "https://files.pythonhosted.org/packages/60/32/ed1b49f4eca183639f1048bc48494c8e24386c865dce1357cd108d5871ea/uvicorn-0.55.0.tar.gz"
    sha256 "b65ae5f0f30cdcbc26a104b93d7d19723aa5f46fec3915a6c247d5795449331c"
  end

  resource "websockets" do
    url "https://files.pythonhosted.org/packages/75/79/590c5f0cc7d1661195aeefccb0e342b79f4c77d368d526d028821a390332/websockets-17.4.tar.gz"
    sha256 "09d3939b70df0c8ad2da145ebd50978bccaee1d565e838b0e7921a34d38571eb"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "terminux", shell_output("#{bin}/terminux --help")
  end
end
