class NuonAT0191327 < Formula
  desc "CLI client for Nuon with Language Server Protocol support"
  homepage "https://www.nuon.co/"
  version "0.19.1327"

  # CLI binary
  if OS.mac? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1327/nuon_darwin_amd64"
    sha256 "fd779696567f64afb61ab9a93bd598c0619e93633a11a4f4e64345c4f5ec4638"
  end

  if OS.mac? && Hardware::CPU.arm?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1327/nuon_darwin_arm64"
    sha256 "4f5e6f14ba62bb3a64d6b16a8b5a114f528e7f0d69680389eaf14d95bc39ecf7"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1327/nuon_linux_amd64"
    sha256 "c0dc3c4f54c8ea2406bff9d7429a1eb1779b18b10ff11cdbb679976d962d77df"
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1327/nuon_linux_arm"
    sha256 "0d2ca3d503d87b88be2e088b4d8a957cd0920d9f67e42082fafddb6ecfdb0b8f"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/cli/0.19.1327/nuon_linux_arm64"
    sha256 "d25d976d81dece1f96c194f6b7451e81af89f62936b6e0cfdbe3d1db4e18d7bc"
  end

  # LSP binary (as a resource)
  if OS.mac? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1327/nuon-lsp_darwin_amd64"
      sha256 "7311c60a79afc6600f71d37a03a5c77a12cce187d96dc6689a681026a636d0af"
    end
  end

  if OS.mac? && Hardware::CPU.arm?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1327/nuon-lsp_darwin_arm64"
      sha256 "c1127c72479bd9ee6bde97da662d3dfbc2e57383b86e496b7e21ff4f8d197b9c"
    end
  end

  if OS.linux? && Hardware::CPU.intel?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1327/nuon-lsp_linux_amd64"
      sha256 "ade1fba1438e7ace7d074ef1b34fc8b28ec8424f736441aad9b150d81b2f331c"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && !Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1327/nuon-lsp_linux_arm"
      sha256 "d5ad98bf180b92b41b89e52c2f24b28f730a56425ab2f9ccf37575fd487eaaf0"
    end
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    resource "lsp" do
      url "https://nuon-artifacts.s3.us-west-2.amazonaws.com/lsp/0.19.1327/nuon-lsp_linux_arm64"
      sha256 "aa01719385a279402a595f90c383693a47f23dfe8cf9e42df22d87caab38d61c"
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
