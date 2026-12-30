class Skein < Formula
  desc "Ask a language model about a directory"
  homepage "https://github.com/honk-industries/skein"
  url "https://github.com/honk-industries/skein/releases/download/v0.5.0/skein-0.5.0-macos-arm64.tar.gz"
  version "0.5.0"
  sha256 "7f0a3d54d03c44b6c78a2932d972e8f5c790d9960960ce2211ac06152d72bc86"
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
  end
end
