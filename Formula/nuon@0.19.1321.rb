class NuonAT0191321 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1321"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1321/nuon_darwin_amd64"
    sha256 "6d55725ed61fe2d71288230762f7325a401a986c4819df8be6518e349cb75c5b"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1321/nuon_darwin_arm64"
    sha256 "3067520f4c15db4f0fce7608c193e31217fda360cb35128de598304a8a754aba"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1321/nuon_linux_amd64"
    sha256 "199a3d1ee55e041e2e26c45a4fee7dcc8764a245ccf97d1def0736bf97366c81"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1321/nuon_linux_arm"
    sha256 "2d543e73a38470763ae5a0918c23ba289e3b9487da71a0750d8ee08414d1459d"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1321/nuon_linux_arm64"
    sha256 "6a99e847216634bfff2c57b8934c70f08088cbd6104c06f289751df6f1d3f72d"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1321/nuon-lsp_darwin_amd64"
      sha256 "4ec1b52e0ec76dfef6a6651f48051b92e32122c655d7770a27e56270f97d2069"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1321/nuon-lsp_darwin_arm64"
      sha256 "11be156eae579d3996c459b98433a7ef74a73f845e4a0530f0b96a393ade1a3c"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1321/nuon-lsp_linux_amd64"
      sha256 "944d979b074193f8c3a375c792f1f3d9af1320e61ccdfdf379ce3d2e7cb52ae0"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1321/nuon-lsp_linux_arm"
      sha256 "55e634380f7dd8544271da834903cb91608eb711a5cfb84a0507d319b56763a3"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1321/nuon-lsp_linux_arm64"
      sha256 "3daf8a0ce5853bde73f6772feb07a70840c2b30f2aff95f013de82ff02cfbe10"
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
