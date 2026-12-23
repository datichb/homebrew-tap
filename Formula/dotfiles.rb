# Écrit par .github/scripts/formule-tap.sh de datichb/dotfiles-publication à chaque version (ADR 0020) : ne pas modifier à la main.
class Dotfiles < Formula
  desc "Ton Mac prêt pour le travail en une commande"
  homepage "https://dotfiles.datiche.fr/"
  url "https://github.com/datichb/dotfiles-publication/archive/refs/tags/v2026.12.23.3.tar.gz"
  sha256 "08a75affe511ed73c6c80dc8f9bf1772a66c1d634a996f7f321996e2ef93e9f4"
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
