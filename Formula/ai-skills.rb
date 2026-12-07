class AiSkills < Formula
  desc "CLI tool for managing AI coding agent skills across multiple agents"
  homepage "https://github.com/kevin-lee/ai-skills"
  license "MIT"

  on_macos do
    on_arm do
      on_tahoe :or_newer do
        url "https://github.com/kevin-lee/ai-skills/releases/download/v2.12.0/aiskills-macos-26-arm64"
        sha256 "7828a9481ec6ccf930083502f64a0c2a7599a0cfc4c187faa7d5d16c3cded09c"
      end
      on_sequoia :or_older do
        url "https://github.com/kevin-lee/ai-skills/releases/download/v2.12.0/aiskills-macos-15-arm64"
        sha256 "0be474013eaf099dbe22358d42855c8b9e2a4ec2e2b20937bb19251d468e7c8d"
      end
    end
    on_intel do
      url "https://github.com/kevin-lee/ai-skills/releases/download/v2.12.0/aiskills-macos-15-intel"
      sha256 "a8ab9760724c5f67f330cfc7bca1769cd6d232ca10d1d80b8f2cb4533cc156b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kevin-lee/ai-skills/releases/download/v2.12.0/aiskills-linux-arm64"
      sha256 "ea20758607413726ad62f0fa28f18ada639a0d5b6a97f99d96c4bebeea8633fe"
    end
    on_intel do
      url "https://github.com/kevin-lee/ai-skills/releases/download/v2.12.0/aiskills-linux-x86_64"
      sha256 "0a41c3021f7c4fc96a4c4d9a37631baed09cb6ffc65700415b92daeebc0929e3"
    end
  end

  def install
    bin_name = if OS.mac?
      if Hardware::CPU.intel?
        "aiskills-macos-15-intel"
      elsif MacOS.version >= :tahoe
        "aiskills-macos-26-arm64"
      else
        "aiskills-macos-15-arm64"
      end
    elsif OS.linux? && Hardware::CPU.arm?
      "aiskills-linux-arm64"
    else
      "aiskills-linux-x86_64"
    end
    bin.install bin_name => "aiskills"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiskills --version 2>&1")
  end
end
