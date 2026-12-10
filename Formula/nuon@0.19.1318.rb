class NuonAT0191318 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1318"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1318/nuon_darwin_amd64"
    sha256 "ed7dccf4501309a9f7263f164b6da8480eb6c60207330c02e0b1e67db9b4198e"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1318/nuon_darwin_arm64"
    sha256 "81a40aa16926f7b54c54595dc777a9f86633d34d8b8a051ff219eb0c69d5935d"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1318/nuon_linux_amd64"
    sha256 "f12671f2f43e039880712cb59724824d5df5d412e8183018cf9ff9412748dfab"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1318/nuon_linux_arm"
    sha256 "e4fdc8e12ef9c7af4df5915158b1fb72f83892d0bc4c9d8b34eb1a4eabacacbd"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1318/nuon_linux_arm64"
    sha256 "03e7f1ba639acfd9d0d31a06e50b676116c97f81b0d8020d723479781f3df1aa"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1318/nuon-lsp_darwin_amd64"
      sha256 "51031d3c59dd537f2768be5c65195bc51de7d4819dbd9d9be42993dda74295b1"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1318/nuon-lsp_darwin_arm64"
      sha256 "9c971aa14f781097998b30a624ea6cd590149fec1ac1dad9854df75c52eecac6"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1318/nuon-lsp_linux_amd64"
      sha256 "c66aab8f6d67a412a85149c4617c5f5a58a82ac54d537ff87c0ea69fa611be30"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1318/nuon-lsp_linux_arm"
      sha256 "47dc7f5204864602383735e9395615c4955e9d9338cc6e73afaf98f7525db664"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1318/nuon-lsp_linux_arm64"
      sha256 "8d1bf5995d35d78dc87a5c79a1c6099ac7c109b1a23a4bf3d77ca708d8b01aed"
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
