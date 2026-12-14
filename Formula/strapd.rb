class Strapd < Formula
  desc "Developer utility belt for encoding, hashing, and data formatting tasks"
  homepage "https://github.com/dhwaneetbhatt/strapd"
  version "1.6.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.1/strapd-macos-x86_64.tar.gz"
      sha256 "3b6219a208971d655b5786384e558b8ec9efa87188d55e454cfeedb72f1365c9"
    end

    on_arm do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.1/strapd-macos-aarch64.tar.gz"
      sha256 "abfe814996ccf72cb6f008ca733e99abf9dfa2956324536b8bf303107d0600a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.1/strapd-linux-x86_64.tar.gz"
      sha256 "f4c72adbc41ed808cf11fa12a9d0c62edc1c4fcd1e4b8b9fa75bd72455511354"
    end

    on_arm do
      url "https://github.com/dhwaneetbhatt/strapd/releases/download/v1.6.1/strapd-linux-aarch64.tar.gz"
      sha256 "53562e83760261361905ffb516c7a46d4d6b20148be59a547104018c9f3b8db7"
    end
  end

  def install
    bin.install "strapd", "strapd-gateway"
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
