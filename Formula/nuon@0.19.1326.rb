class NuonAT0191326 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1326"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1326/nuon_darwin_amd64"
    sha256 "73f50281cad4c45ee18696c48797ccd4fdb94e6cf030e0ae8b0c2b68a8b45ff2"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1326/nuon_darwin_arm64"
    sha256 "d5644981738b84779a3f17a7348058593ec0ac2ab6f322d768b6f3700fc01fab"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1326/nuon_linux_amd64"
    sha256 "86a50c05bebeee4d05cce528d2ac0c82b41140568115dd55851fb01487585d11"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1326/nuon_linux_arm"
    sha256 "59c7a891c2ab38841b451cbf58899c1efd7219047abe577fea4142a7380dc412"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1326/nuon_linux_arm64"
    sha256 "89b7541e7e5b476dd600c197d98ee47b13d5841539064a65c910edf096aea506"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1326/nuon-lsp_darwin_amd64"
      sha256 "c21d023c94133a924d7b30c57b325ca5cd702b842cf99d21a51f056716b6c59a"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1326/nuon-lsp_darwin_arm64"
      sha256 "9541baea40d5047f6557b99fe9e5a5d5489b62a5ee31d645c284823a8dac5f75"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1326/nuon-lsp_linux_amd64"
      sha256 "03c071ce0480b4b545f8762266bbb2d3d074c4019f4ecfa19e095609215d17c3"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1326/nuon-lsp_linux_arm"
      sha256 "14b182fa2c8bbeff4c5b8e616a1ea3baed1fce9618c5bb41ee63dbd7c76ecc31"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1326/nuon-lsp_linux_arm64"
      sha256 "7b44e6af0ca973205184540027b7f98a83dd60ddf01be30f930d0470af0e2ee0"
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
