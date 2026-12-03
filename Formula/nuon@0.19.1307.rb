class NuonAT0191307 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1307"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1307/nuon_darwin_amd64"
    sha256 "e264f007017bb02ef67e97a669f72b36226dcfd9fb45143853d48aa7394d064a"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1307/nuon_darwin_arm64"
    sha256 "f20e152a98faf161db94dafca997d9fd66e120a94dafb9b9547fb47fe93fc50d"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1307/nuon_linux_amd64"
    sha256 "8dc753ba459f305c07a9d74b2ee805c7c86c3a8ded34aee40a08003d7bcf24c9"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1307/nuon_linux_arm"
    sha256 "89c3a18c9f231fa820374a4a19151945f7eec07162e9fb029b8a70e291a71b9c"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1307/nuon_linux_arm64"
    sha256 "0f9d931a85a42d704afc7eacd6eaf9e93377c15b76e065f5c6daa705af8c8406"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1307/nuon-lsp_darwin_amd64"
      sha256 "5f29ad3dfbd9a79f7202de01e84eb5c3b9b20961aeeca65eac45b297a6867269"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1307/nuon-lsp_darwin_arm64"
      sha256 "3ec298edc4dfb20362a73df137472ae63013f345ba7bc7e490ebdce6bda3c687"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1307/nuon-lsp_linux_amd64"
      sha256 "040a8549ff7e1df9f285194f27ef171d8af3af4fcb31dfcce4281dc34d907f4d"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1307/nuon-lsp_linux_arm"
      sha256 "6d881397e247431d8262be1764c65428d45679456028865394eea05aad7ce1f4"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1307/nuon-lsp_linux_arm64"
      sha256 "b51f70887518dbe53d405f6c2bb1e9fc44a8c0685d2a1288c7568449945f8388"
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
