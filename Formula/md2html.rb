# SPDX-License-Identifier: MIT OR Apache-2.0
# Copyright (c) 2026 Sky, LLC
#
# md2html's Homebrew formula. brew-publish.yml writes it for each release
# from the template packaging/homebrew/md2html.rb in githubrobbi/md2html,
# with the release's URLs and SHA-256s, and pushes it to the tap: change
# it there, not in the tap. The version is read from the URLs (`vX.Y.Z`).
class Md2html < Formula
  desc "Markdown in, one complete web page out"
  homepage "https://github.com/githubrobbi/md2html"
  license all_of: [
    { any_of: ["MIT", "Apache-2.0"] },
    "BSD-3-Clause",
  ]

  on_macos do
    on_arm do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.8/md2html-macos-arm64.zip"
      sha256 "1cbc608c85337fabce5744050ba11234c58bf004ab47079b0788ae8a22870f53"
    end
    on_intel do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.8/md2html-macos-x64.zip"
      sha256 "f16881f7374da64c3848fbe4b11949789e7e53f8d89ce9f9e3df3c44c4c6fbfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.8/md2html-linux-arm64.zip"
      sha256 "5bb6b936cfc58f90d5556b370fc885d3ba88937a547026882ccb82a685a282f5"
    end
    on_intel do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.8/md2html-linux-x64.zip"
      sha256 "72503d250d7faf14eccca9854e86b1f4b75922d0b2f145e8bb33302101d10448"
    end
  end

  def install
    # The ZIP's single root directory holds the binary plus both licence
    # texts, NOTICE, README and CHANGELOG (release.yml's stage_bundle).
    bin.install "md2html"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/md2html --version")
  end
end
