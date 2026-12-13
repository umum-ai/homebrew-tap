class Sandcastle < Formula
  desc "Throwaway staging environments for changes across several GitHub repositories"
  homepage "https://umum-ai.github.io/sandcastle/"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/umum-ai/sandcastle/releases/download/v0.1.1/sandcastle-aarch64-apple-darwin"
      sha256 "9f395b38fcaf43cdfa839bb1b9460f737852e46d7b8e1bece192fdb9ff407efe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/umum-ai/sandcastle/releases/download/v0.1.1/sandcastle-aarch64-unknown-linux-musl"
      sha256 "0c8cde32e801036111d01d6e51e1aa8df8ae12b7a22de87939ab38e49762ea77"
    end
    on_intel do
      url "https://github.com/umum-ai/sandcastle/releases/download/v0.1.1/sandcastle-x86_64-unknown-linux-musl"
      sha256 "93011b26d5faf940ecc18881188fca1cbdfab029533413a6794fcf0865fbf378"
    end
  end

  def install
    bin.install Dir["sandcastle-*"].first => "sandcastle"
  end

  test do
    assert_equal "sandcastle #{version}", shell_output("#{bin}/sandcastle --version").strip
  end
end
