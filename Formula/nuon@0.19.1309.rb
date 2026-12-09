class NuonAT0191309 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1309"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1309/nuon_darwin_amd64"
    sha256 "bb9045734f75a747e545c158ac8a8008789cb904e9d672396b8d9cd514bff895"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1309/nuon_darwin_arm64"
    sha256 "8013b5e0e1a634e0375b6615f920cf25ea047a331a758ddaeaf6d712af46daaa"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1309/nuon_linux_amd64"
    sha256 "b05d1d93f1d06a0395ecb4b4b39aba3a08e1df2ced7f026d80278487f49922f5"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1309/nuon_linux_arm"
    sha256 "1be27334cb301fe8c8963910a79b5cef2029a29da0a48124d520bec6cb90fef1"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1309/nuon_linux_arm64"
    sha256 "3d26e70052f5edffd406117e088d3f82b2fedaef53850a78ee19442fbf626f00"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1309/nuon-lsp_darwin_amd64"
      sha256 "d5111e9281ab89747999ee3c1a10340421c08328defea4d132c9164963b14428"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1309/nuon-lsp_darwin_arm64"
      sha256 "ff93c3fc27a58990966036555e83ef53e1fa0d59943e95d01884fb6e79a37172"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1309/nuon-lsp_linux_amd64"
      sha256 "1d41b702937d81fb3fce6ff88778b4285edff4fa065cd9b7cdac4953f5b761ff"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1309/nuon-lsp_linux_arm"
      sha256 "6a27b590273da068a9159442c0673c75b031314831731fb0acdb8ad8375e4814"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1309/nuon-lsp_linux_arm64"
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
