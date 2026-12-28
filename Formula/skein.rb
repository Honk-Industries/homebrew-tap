class Skein < Formula
  desc "Ask a language model about a directory"
  homepage "https://github.com/honk-industries/skein"
  url "https://github.com/honk-industries/skein/releases/download/v0.2.0/skein-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "86c2b95adbe23a7fec01f67a2a3308f9d244b3ffc071e2a408e28bd747f4a1d9"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["bin/*"]
    man1.install "share/man/man1/skein.1"
    zsh_completion.install "share/zsh/site-functions/_skein"
    bash_completion.install "share/bash-completion/completions/skein"
    doc.install Dir["share/doc/skein/*"]
  end

  def caveats
    <<~EOS
      After an upgrade, close any open Skein windows and run skein again.
      Settings and threads live in ~/.config/skein and ~/.local/state/skein and are preserved across upgrades and removal.
    EOS
  end

  test do
    assert_equal "skein #{version}\n", shell_output("#{bin}/skein -V")
    assert_match "skein_tools", shell_output("#{bin}/skein tools -j")
    assert_match "Sign in to ChatGPT", shell_output("#{bin}/skein-login --help")
  end
end
