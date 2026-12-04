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
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.9/md2html-macos-arm64.zip"
      sha256 "8bf7a18b346cd4cb23a6a911b321e3c209a9aea41ddacbc706a62eafb8d7039f"
    end
    on_intel do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.9/md2html-macos-x64.zip"
      sha256 "07cdcb1372f69c32f44f03364df204f100562a16d7ed8527b58540d398697e64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.9/md2html-linux-arm64.zip"
      sha256 "fd640bef6a9f2eacd319b8f211e2ff54b8e6ecf8795c52b51a785be98fe3a3d3"
    end
    on_intel do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.9/md2html-linux-x64.zip"
      sha256 "a64bce652415fb8de571836a418732036e29843691a9bbc467a523fb94e58cfb"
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
