class Jjq < Formula
  desc "Lightweight local merge queue for Jujutsu (jj)"
  homepage "https://github.com/paulsmith/jjq"
  version "0.2.0"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/paulsmith/jjq/releases/download/v0.2.0/jjq-0.2.0-aarch64-darwin.tar.gz"
      sha256 "4aee03b44656e9beb906bb55eb6c333989c7ebf41e20d0a9b345835c28208f77"
    end
    on_intel do
      url "https://github.com/paulsmith/jjq/releases/download/v0.2.0/jjq-0.2.0-x86_64-darwin.tar.gz"
      sha256 "c0fc3a9fce2851a5fe822abc8740866a9f8726303d72111bd0cc6a1bf4edbc8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paulsmith/jjq/releases/download/v0.2.0/jjq-0.2.0-aarch64-linux.tar.gz"
      sha256 "bac2fee2dfdf931a5b228b29e4a259b53f9b41fb4fe8ce1bc574bc29512f5118"
    end
    on_intel do
      url "https://github.com/paulsmith/jjq/releases/download/v0.2.0/jjq-0.2.0-x86_64-linux.tar.gz"
      sha256 "d2f814a611ce73d73fe7c9c988bec70d3d5eb280151d80a443a731ac6eb35886"
    end
  end

  depends_on "jj"

  def install
    bin.install "bin/jjq"
    man1.install "share/man/man1/jjq.1.gz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jjq --version")
  end
end
