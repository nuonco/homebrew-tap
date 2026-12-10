class NuonAT0191311 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1311"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1311/nuon_darwin_amd64"
    sha256 "eee9cc518a139f0dc01f2eb2a4384bbc5b7ee57e08cc5295416e9f49d67069b4"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1311/nuon_darwin_arm64"
    sha256 "054417c9675d95cc874ce5d3b35afd242ede28e6e14325305f065d87c02dcda2"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1311/nuon_linux_amd64"
    sha256 "23ccb2e1691247c807b318e014c97e78ab1f00f0ee3d7a28e79797fdbac51098"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1311/nuon_linux_arm"
    sha256 "796b09e203a1789bc55ef4ee781134c4fc256d834e8e4774d5804a9543a17f83"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1311/nuon_linux_arm64"
    sha256 "328212327ea0d694e287c0d1e4fc4b98b1109dc4a4d04b9872c971e65e4dc018"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1311/nuon-lsp_darwin_amd64"
      sha256 "8f238c446f8cfe0608809e0d76f2102cf40587a2b374ef6065780a334ff2c655"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1311/nuon-lsp_darwin_arm64"
      sha256 "100ff3d6b3a565663c79da1d18747cea628edec0724cb0f0c16b0ae094eed9d3"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1311/nuon-lsp_linux_amd64"
      sha256 "aa0e0477de5fbb282a4e69f5f2a5a50155ed5b668045397647dc649be3658ef3"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1311/nuon-lsp_linux_arm"
      sha256 "1c183537286f7fda185f8a330224ee4eb82b04e87d702db22766c575477bb83e"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1311/nuon-lsp_linux_arm64"
      sha256 "d24e80dd1c95a05657fa3dc2b8f6df1a07e651749a976593420dbfbc40e62f01"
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
