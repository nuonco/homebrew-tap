class NuonAT0191306 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1306"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1306/nuon_darwin_amd64"
    sha256 "45bbd741be65f7b755d27d24534b67ab2e4e5c43c310d7f8c88f824f273794ca"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1306/nuon_darwin_arm64"
    sha256 "c7dbfe83273e497811ca2ae52a272459fb6bcef8cad1df2bb7f135b617783923"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1306/nuon_linux_amd64"
    sha256 "03d48f6a242f17afbee12c1d7b0a5839876cadd2acc0ace1a93d7344da869044"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1306/nuon_linux_arm"
    sha256 "80c2165ad051c4d7ecbf2a80d11dd0af9c79e63c1208c57aa21fa7696625cf82"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1306/nuon_linux_arm64"
    sha256 "98a0020a45404f2827e4eed2ed21bb30bcded67397ee0fe6fc6f5996ae9dc07a"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1306/nuon-lsp_darwin_amd64"
      sha256 "d7dc9e3e5907d11a8c6fecef5db51113984ebb2d25c4e2fd8581c9186abfc1ee"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1306/nuon-lsp_darwin_arm64"
      sha256 "db605e4a986cb6b5b9e74fabd13297814b0b39a5cea41d51ee7f5f086c28b74f"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1306/nuon-lsp_linux_amd64"
      sha256 "fb6e33f4accc4780c348264111a4e570ace60d852e8750b2985a426c42bb5a48"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1306/nuon-lsp_linux_arm"
      sha256 "0ad54c0a861a0062d1ec24297c3765a0f73e109314e57f635f5b29b73ce0db98"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1306/nuon-lsp_linux_arm64"
      sha256 "92582297f318f61b8c1b759f34b91404edab21180f16a537790ca35727563f71"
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
