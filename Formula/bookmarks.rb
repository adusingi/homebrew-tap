class Bookmarks < Formula
  desc "Save, search, list and export your Bookmarks from a terminal or an agent"
  homepage "https://github.com/adusingi/bookmarks/tree/main/crates/bookmarks-cli"
  version "0.1.0"
  license "MIT"

  base = "https://github.com/adusingi/bookmarks/releases/download/cli-v0.1.0"

  on_macos do
    on_arm do
      url "#{base}/bookmarks-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "f0098aaaf0f0f51fe769f6003bed3cb8dc303055bdac695a037e0e68379ba097"
    end
    on_intel do
      url "#{base}/bookmarks-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "c1c9a991e619d84b3017f2f28340b37db22a875836934cd9333d80d1ef99c840"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/bookmarks-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6020630efb74df54b2778442d30af03186659bd6dba82a1c9a81b1c815e0e2c2"
    end
    on_intel do
      url "#{base}/bookmarks-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "338bca6f28ce1dc43c9876c630c4bd40f3e3cfe3da035696efc823267f4e53ca"
    end
  end

  def install
    bin.install "bookmarks"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bookmarks --version")
    dry_run = shell_output("#{bin}/bookmarks save https://example.com/ --dry-run --json")
    assert_match '"dryRun":true', dry_run
  end
end
