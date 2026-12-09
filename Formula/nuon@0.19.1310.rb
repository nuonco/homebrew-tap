class NuonAT0191310 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1310"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1310/nuon_darwin_amd64"
    sha256 "745bf3ef3c5c6efdea8df11e63743d8ca7edf07df34fb5d1f3c7c5729d0141f6"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1310/nuon_darwin_arm64"
    sha256 "3d7dec8c5fece03b1527c3227c9012953985df164e71fad98967457862a359ea"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1310/nuon_linux_amd64"
    sha256 "a89e6cfa5b2d3e069b182675ac8dc2f4e961e97925f137c20247e7fd705d2e3b"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1310/nuon_linux_arm"
    sha256 "33c02645c831a4b4c5c4dca949635d24b6aa941a118a2a57e1bea8dc49846acf"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1310/nuon_linux_arm64"
    sha256 "95daf6348dbe4356c7f6f08b25531c6f7f86f4b6a6ee3feeb8ff40f9d94d9a92"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1310/nuon-lsp_darwin_amd64"
      sha256 "d5111e9281ab89747999ee3c1a10340421c08328defea4d132c9164963b14428"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1310/nuon-lsp_darwin_arm64"
      sha256 "ff93c3fc27a58990966036555e83ef53e1fa0d59943e95d01884fb6e79a37172"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1310/nuon-lsp_linux_amd64"
      sha256 "1d41b702937d81fb3fce6ff88778b4285edff4fa065cd9b7cdac4953f5b761ff"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1310/nuon-lsp_linux_arm"
      sha256 "6a27b590273da068a9159442c0673c75b031314831731fb0acdb8ad8375e4814"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1310/nuon-lsp_linux_arm64"
      sha256 "c2c51918da26187cbca2fec0c30466faee47501ee775c6c3c18d3aee64eca4e7"
    end
  end

  def install
    # Determine CLI binary filename based on platform
    if OS.mac? && Hardware::CPU.intel?
      cli_filename = "nuon_darwin_amd64"
      lsp_filename = "nuon-lsp_darwin_amd64"
    elsif OS.mac? && Hardware::CPU.arm?
      cli_filename = "nuon_darwin_arm64"
      lsp_filename = "nuon-lsp_darwin_arm64"
    elsif OS.linux? && Hardware::CPU.intel?
      cli_filename = "nuon_linux_amd64"
      lsp_filename = "nuon-lsp_linux_amd64"
    elsif OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
      cli_filename = "nuon_linux_arm"
      lsp_filename = "nuon-lsp_linux_arm"
    elsif OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      cli_filename = "nuon_linux_arm64"
      lsp_filename = "nuon-lsp_linux_arm64"
    end

    # Install CLI binary
    bin.install cli_filename => "nuon"

    # Install LSP binary from resource
    resource("lsp").stage do
      bin.install lsp_filename => "nuon-lsp"
    end
  end

  test do
    system "#{bin}/nuon", "version"
    system "#{bin}/nuon-lsp", "--help"
  end
end
