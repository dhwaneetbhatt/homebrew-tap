class Strapd < Formula
  desc "Developer utility belt for encoding, hashing, and data formatting tasks"
  homepage "https://github.com/dhwaneetbhatt/strapd"
  version "1.6.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.0/strapd-macos-x86_64.tar.gz"
      sha256 "90c91eeaa9bf20bcd3bea5586cc02e3ce7a282c00c60457fd94375a6f3087293"
    end

    on_arm do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.0/strapd-macos-aarch64.tar.gz"
      sha256 "0fb018b27790801c78ec6a5087f9dc216e1c4134b20ef73701721c53a600516c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.0/strapd-linux-x86_64.tar.gz"
      sha256 "cfc67b55841be0151046e84efdd04b27a6193c6ec1ff90a53c6fb43d549a180d"
    end

    on_arm do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.0/strapd-linux-aarch64.tar.gz"
      sha256 "49697025587156d47daa369b08167d3e649b0ed06849a5b5d047e3dd985abe75"
    end
  end

  def install
    bin.install "strapd"
  end

  test do
    # Test basic functionality
    assert_match "HELLO WORLD", shell_output("#{bin}/strapd str upper 'hello world'")

    # Test version output
    system bin/"strapd", "--version"

    # Test help output
    system bin/"strapd", "--help"

    # Test UUID generation
    output = shell_output("#{bin}/strapd uuid v4")
    assert_match(/^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i, output.strip)

    # Test encoding
    assert_match "aGVsbG8=", shell_output("#{bin}/strapd base64 encode hello")
  end
end
