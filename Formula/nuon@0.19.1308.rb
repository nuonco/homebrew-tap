class NuonAT0191308 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1308"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1308/nuon_darwin_amd64"
    sha256 "38586d5f51592ea8effdd6ff0334427fb74d45848c9e292c43a1b835d8f38083"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1308/nuon_darwin_arm64"
    sha256 "f0dcd68e30238090c37e1710e67c1f3d8d353a5b6bc18acf9e88c54479c149aa"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1308/nuon_linux_amd64"
    sha256 "afce3957f6dadb110fd7603ec3e67cb4a60daa41a9522aed8ab177fafb3b6447"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1308/nuon_linux_arm"
    sha256 "9206ac2260bf05021e84823b7a400007df3a77f954c577358da036a4971aeea0"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1308/nuon_linux_arm64"
    sha256 "6e895e06c7d3a4e0ab578a9eb3d3bd0afca0e7ce4ea4927884bfa939bf5ed2a4"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1308/nuon-lsp_darwin_amd64"
      sha256 "cbf4b9632198e69041e98fcd7d7af66eafb28add0f3e2bef435db0499804ae00"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1308/nuon-lsp_darwin_arm64"
      sha256 "b44cd377caede0779864b9bccbe4ef83432bc4a6225b2b291d89c2ae2263bad0"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1308/nuon-lsp_linux_amd64"
      sha256 "64954615df989e69d1054f034549ce90f9e7da7548066c4f2e0d9000c25dc9fd"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1308/nuon-lsp_linux_arm"
      sha256 "8674539700d6ec3d49cc566834e170faf2fab40cb781adfcae605cf30ec3953e"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1308/nuon-lsp_linux_arm64"
      sha256 "98b8ab4476ea982a03caea7b37beeef67a38d9d2880000f8f47267ea366cff32"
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
