class NuonAT0191322 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1322"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1322/nuon_darwin_amd64"
    sha256 "e04afbca1a34a9e58e9f16d9fe4825334b04138de06755b5bc597df79186f4b8"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1322/nuon_darwin_arm64"
    sha256 "7e51dddc5112d9dcda2be8df243843cbcf5f2739592fcc97c169990816d2d81d"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1322/nuon_linux_amd64"
    sha256 "963282f3ba5881be5f9ea32c5f15acb673d8dffc88ea5bc71fbf0227d9fdc7e4"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1322/nuon_linux_arm"
    sha256 "61f5e8d06baa54517d1c49cd03284474570a49b81ccf958a6fac637014f6a7ab"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1322/nuon_linux_arm64"
    sha256 "4a522ff82ec716dbe00ed01779612612558e1f42f55910f174bd0652de24d659"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1322/nuon-lsp_darwin_amd64"
      sha256 "7d4f1b34f0d9347c3b10a03bc57ad5d00069fcad868e085ea532ff929e996d15"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1322/nuon-lsp_darwin_arm64"
      sha256 "e4cdaf5cedb45829e8bc2e5fa71090ce6f804a8cbd5ba0d7090c4b8a448da30f"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1322/nuon-lsp_linux_amd64"
      sha256 "d268c6237f6e9428fc26d95ec1a150a77cc2d9e59c636c5b02f82df2e29608c3"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1322/nuon-lsp_linux_arm"
      sha256 "8c2035873d9bdb9bb3522b2ba0fac7ac209662f2f9b673436ae75ea134ca1669"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1322/nuon-lsp_linux_arm64"
      sha256 "211ce1ee61f7589f4d6a3291a7a442bbb18915a99d23d5993a707fee1bbeb392"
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
