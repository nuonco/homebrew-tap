class NuonAT0191320 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1320"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1320/nuon_darwin_amd64"
    sha256 "5abbc8a11892ebc564f028c7589805e63d928cdce642a38e68691d21ca81e7d7"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1320/nuon_darwin_arm64"
    sha256 "cdd13ae8bdaec3958f33b356e96b565cc267bb489383c178d214edc6cc12770f"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1320/nuon_linux_amd64"
    sha256 "7b6134a564b80dca1e1d6ea033e5e1977d754a30a62584be34a292b57b7a0b59"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1320/nuon_linux_arm"
    sha256 "c72f755378321b6d4e0a03bcbcabcae8b73d7681d4ae9f49c198c78a274fcf71"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1320/nuon_linux_arm64"
    sha256 "90e51469bc7f77774838e56f7e77fb6c2f78d8b49c4495f5c10d2cff554fb53a"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1320/nuon-lsp_darwin_amd64"
      sha256 "4ec1b52e0ec76dfef6a6651f48051b92e32122c655d7770a27e56270f97d2069"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1320/nuon-lsp_darwin_arm64"
      sha256 "11be156eae579d3996c459b98433a7ef74a73f845e4a0530f0b96a393ade1a3c"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1320/nuon-lsp_linux_amd64"
      sha256 "944d979b074193f8c3a375c792f1f3d9af1320e61ccdfdf379ce3d2e7cb52ae0"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1320/nuon-lsp_linux_arm"
      sha256 "55e634380f7dd8544271da834903cb91608eb711a5cfb84a0507d319b56763a3"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1320/nuon-lsp_linux_arm64"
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
