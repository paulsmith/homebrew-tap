# typed: false
# frozen_string_literal: true

class Jjq < Formula
  desc "Lightweight local merge queue for Jujutsu (jj)"
  homepage "https://github.com/paulsmith/jjq"
  version "0.1.0"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/paulsmith/jjq/releases/download/v0.1.0/jjq-0.1.0-aarch64-darwin.tar.gz"
      sha256 "0b4e9d194aa7354ca460a3861ac8bea6be3b066b3b2801766a88f95cf8ce7304"
    end
    on_intel do
      url "https://github.com/paulsmith/jjq/releases/download/v0.1.0/jjq-0.1.0-x86_64-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/paulsmith/jjq/releases/download/v0.1.0/jjq-0.1.0-aarch64-linux.tar.gz"
      sha256 "ed55fe8249aa6437cc34cad86cac03d616c8ee42e0b77723bcef2fef3b8885d4"
    end
    on_intel do
      url "https://github.com/paulsmith/jjq/releases/download/v0.1.0/jjq-0.1.0-x86_64-linux.tar.gz"
      sha256 "bb51bc622126f7e9db4d25e8ef69d131d7f6b1fd282c8a209f3565bb0b97b3bd"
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
