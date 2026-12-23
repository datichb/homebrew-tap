# Écrit par .github/scripts/formule-tap.sh de datichb/dotfiles-publication à chaque version (ADR 0020) : ne pas modifier à la main.
class Dotfiles < Formula
  desc "Ton Mac prêt pour le travail en une commande"
  homepage "https://dotfiles.datiche.fr/"
  url "https://github.com/datichb/dotfiles-publication/archive/refs/tags/v2026.12.23.2.tar.gz"
  sha256 "2dcbb6bd44cb7e280305e71dcbee2e8b1d774c30d5bb029becf0d6bc0188f554"
  license "MIT"

  depends_on "chezmoi"
  depends_on "git"
  depends_on :macos

  def install
    # Tout l'instantané, fichiers cachés compris (.chezmoiroot dit à chezmoi où est la config)
    libexec.install Dir.glob("*", File::FNM_DOTMATCH) - %w[. ..]
  end

  def caveats
    <<~TEXTE
      Pour installer la config de ton Mac (une fois) :
        #{opt_libexec}/install.sh
      Ensuite, les mises à jour : dotfiles update
    TEXTE
  end

  test do
    assert_path_exists libexec/"install.sh"
    assert_path_exists libexec/".chezmoiroot"
    assert_equal "v#{version}", (libexec/"VERSION").read.strip
  end
end
