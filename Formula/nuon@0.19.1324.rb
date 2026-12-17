class NuonAT0191324 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1324"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1324/nuon_darwin_amd64"
    sha256 "a3cabd68b4e19a5e7a739f69fbf6e508975df22003c3b3e4ac3103c9be93ee08"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1324/nuon_darwin_arm64"
    sha256 "ee58ccda379a79cf021df28711e6bddf8f6dd0ed106302c8eec9a3c16afed5d5"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1324/nuon_linux_amd64"
    sha256 "b555a12fc1eecf0805f5cd7bea94cc9b2a4192cfd303fb64cca522101f51d0fe"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1324/nuon_linux_arm"
    sha256 "7343fa59869dd60ffe84e317fa4a263d2bfee848adae966feabdb2933f50ddda"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1324/nuon_linux_arm64"
    sha256 "9808e3907ec87ded5907030798d0b3c80b8299accb2868c8aa8812805601c0e1"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1324/nuon-lsp_darwin_amd64"
      sha256 "5513bcd495284990d5282de06b4175f1a1a00dcfb72e813328b123d9fa8f03a3"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1324/nuon-lsp_darwin_arm64"
      sha256 "fe87bc89bb80e745d1657612cd3ba9fabe4495338efe5d8cd7ec1d4b571325ee"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1324/nuon-lsp_linux_amd64"
      sha256 "13439e42e1dfa13901c92d834d8dd00d977c93e5e6b25710b6ce405343539dc5"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1324/nuon-lsp_linux_arm"
      sha256 "239e9b59aa3b73cada5260332ba45efd96bce16322f9e35f949fc685104b1d09"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1324/nuon-lsp_linux_arm64"
      sha256 "ca256b939c0a38ef9463c6abdff022eb3976e9fec12c868d4e2dbc8067c50b56"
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
