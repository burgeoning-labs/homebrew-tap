class Tjati < Formula
  desc "Tasks, goals and habits in your terminal, for you and your agents"
  homepage "https://docs.tjati.com/integrations/cli"
  version "0.0.2"
  license :cannot_represent

  livecheck do
    url "https://tjati.com/cli/latest.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://tjati.com/cli/tjati-macos-arm64.tar.gz"
      sha256 "0d82807a8b62a887b8606b2f3ffa3710d1ac63041d40d881e780eab45e313b4f"
    end
    on_intel do
      url "https://tjati.com/cli/tjati-macos-x64.tar.gz"
      sha256 "0c5775c21800055cbd9753b4c7264d0ecb92a759e0f5d227abc5eb202ae20e13"
    end
  end

  on_linux do
    on_arm do
      url "https://tjati.com/cli/tjati-linux-arm64.tar.gz"
      sha256 "34fe2e64e04887e941e5e8402593228fd73ffc0a75b8d5e7db331b4331e99079"
    end
    on_intel do
      url "https://tjati.com/cli/tjati-linux-x64.tar.gz"
      sha256 "f50a07928c3c14497690f5b96e3bc51851a26a32942674f4db10fdd7acde1c67"
    end
  end

  def install
    bin.install "tjati"
    # The program looks for its Keychain helper in its own directory.
    bin.install "tjati-keychain" if OS.mac?
    generate_completions_from_executable(bin/"tjati", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tjati --version")
  end
end
