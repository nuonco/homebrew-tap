class NuonAT0191305 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1305"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1305/nuon_darwin_amd64"
    sha256 "d546ce54bdfc3df8c45653714a8a114776a0aecbf6824ec9c8cb6033cc85b1f5"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1305/nuon_darwin_arm64"
    sha256 "69f50c0bf7344efa3cc137b6c37d5c37f0e89ad90418385da905dec0ac1b263a"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1305/nuon_linux_amd64"
    sha256 "355cfd6547e24c310d441d1f984f7f4e392ce7354185c49f86ef08688e352240"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1305/nuon_linux_arm"
    sha256 "99eddc8128d000508f3bb6532e3931d45ce2e49be6c9d8223fe1284054859c0b"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1305/nuon_linux_arm64"
    sha256 "1e39ddadd790ecfa116b41b774c7d3cb469425795ef9f6cca16fd6cec658ea51"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1305/nuon-lsp_darwin_amd64"
      sha256 "d7dc9e3e5907d11a8c6fecef5db51113984ebb2d25c4e2fd8581c9186abfc1ee"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1305/nuon-lsp_darwin_arm64"
      sha256 "db605e4a986cb6b5b9e74fabd13297814b0b39a5cea41d51ee7f5f086c28b74f"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1305/nuon-lsp_linux_amd64"
      sha256 "fb6e33f4accc4780c348264111a4e570ace60d852e8750b2985a426c42bb5a48"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1305/nuon-lsp_linux_arm"
      sha256 "0ad54c0a861a0062d1ec24297c3765a0f73e109314e57f635f5b29b73ce0db98"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1305/nuon-lsp_linux_arm64"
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
