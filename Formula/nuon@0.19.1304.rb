class NuonAT0191304 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1304"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1304/nuon_darwin_amd64"
    sha256 "e821ad2652e53cb1cfa5fa47de084ca9a18c88689f194c118c70422a6c130d4a"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1304/nuon_darwin_arm64"
    sha256 "3c919d098477d4d482bb35fcdee6fc6223b11126723af9c63a8fca0828f6a77c"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1304/nuon_linux_amd64"
    sha256 "88d64a32b45d19ad11dfa2560f7f54d413c7b7ed625671be1dc3e09bbb20fd77"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1304/nuon_linux_arm"
    sha256 "4bc7adf61276cdb3e8ecfb6f3fc1e4ca2e253accaa7aacfb93314c423082bdd6"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1304/nuon_linux_arm64"
    sha256 "fce29cc8b2bb358d52790bd88ac55c83c546c6eb3df64664b34a79f4a6cdde21"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1304/nuon-lsp_darwin_amd64"
      sha256 "3b2b5e656224d71e5490b205e3b2d583698cf6e7389f35bd30d5fadf8d82e485"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1304/nuon-lsp_darwin_arm64"
      sha256 "c91d7e9e7f750f5007cbea76d79c559be19889e4af6bb8b21ed69d9d03a3f299"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1304/nuon-lsp_linux_amd64"
      sha256 "5f084976fa7a7fe1fd3e2d55bf45b2c6873075bc90b8311a1936de773b2dc796"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1304/nuon-lsp_linux_arm"
      sha256 "948f9f090b42bb63fe02ce2b4c8f10e70b3167e23d6bfbe32447fc39d3ee59ab"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1304/nuon-lsp_linux_arm64"
      sha256 "686ce3d8a6a49306b3a2a3aef2e9e41f6cb594c87a367b00adb3f9e687f92fa0"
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
