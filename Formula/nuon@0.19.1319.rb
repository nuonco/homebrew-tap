class NuonAT0191319 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1319"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1319/nuon_darwin_amd64"
    sha256 "df6b28b5e663400ceab0858a0d30cc8281f4923f493f2ce1c9d673ad5582a0ab"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1319/nuon_darwin_arm64"
    sha256 "8f8eebf577e0012c26d3821eacb0040f4cd98b24cc774eb690234bd07fdd4c74"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1319/nuon_linux_amd64"
    sha256 "36dfe4f289a11f44d882cd57be8822750e5d46741f8ea7c62155a3b02011accf"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1319/nuon_linux_arm"
    sha256 "138c869ce85ad9f454e5bac601ad1b2bedcbbea7b2a435422269b1a10bf6aeac"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1319/nuon_linux_arm64"
    sha256 "4fa20ae31e6a687ba6cf5ba40ee7b2eb7ff1281aee45afdd98c1e580dc5c17ea"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1319/nuon-lsp_darwin_amd64"
      sha256 "51031d3c59dd537f2768be5c65195bc51de7d4819dbd9d9be42993dda74295b1"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1319/nuon-lsp_darwin_arm64"
      sha256 "9c971aa14f781097998b30a624ea6cd590149fec1ac1dad9854df75c52eecac6"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1319/nuon-lsp_linux_amd64"
      sha256 "c66aab8f6d67a412a85149c4617c5f5a58a82ac54d537ff87c0ea69fa611be30"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1319/nuon-lsp_linux_arm"
      sha256 "47dc7f5204864602383735e9395615c4955e9d9338cc6e73afaf98f7525db664"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1319/nuon-lsp_linux_arm64"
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
