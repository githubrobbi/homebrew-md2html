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
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.10/md2html-macos-arm64.zip"
      sha256 "7f88afa07bbaf6de79ead0f5aa51073dcabd7015427997faf5faad5677557f95"
    end
    on_intel do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.10/md2html-macos-x64.zip"
      sha256 "55fe6dfa9370b425c663bbd22cb393d41bdb00612fe29662be7f24db0d03188a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.10/md2html-linux-arm64.zip"
      sha256 "14dcacb30afe1d5ee8c4c6af364ce7fcae9aa50066e24a931876d306c0e18b06"
    end
    on_intel do
      url "https://github.com/githubrobbi/md2html/releases/download/v0.8.10/md2html-linux-x64.zip"
      sha256 "a6749e7e35595552e58948473d00684bc8ddba8a12d9adbe42aef082c9843080"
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
