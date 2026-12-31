class Tjati < Formula
  desc "Tasks, goals and habits in your terminal, for you and your agents"
  homepage "https://docs.tjati.com/integrations/cli"
  version "0.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/burgeoning-labs/homebrew-tap/releases/download/tjati-0.0.1/tjati-macos-arm64.tar.gz"
      sha256 "e53c195cfe4a224b3990337744fc10882f948ca883241352b17d3f6659aa76dd"
    end
    on_intel do
      url "https://github.com/burgeoning-labs/homebrew-tap/releases/download/tjati-0.0.1/tjati-macos-x64.tar.gz"
      sha256 "dad07ec73d9bfe9c8d537c1cd290b7f3625ce40a18210991b3f5191c5d2de5b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/burgeoning-labs/homebrew-tap/releases/download/tjati-0.0.1/tjati-linux-arm64.tar.gz"
      sha256 "010962fa62c284d54fececaa7339306e54592f1725b7d605d380e1152c545360"
    end
    on_intel do
      url "https://github.com/burgeoning-labs/homebrew-tap/releases/download/tjati-0.0.1/tjati-linux-x64.tar.gz"
      sha256 "ac37212dc1561a1fdb23861f7f5dd94a8abcc94f2f2b932c65b5af01334ee944"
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
