class TermiOs < Formula
  desc "Gestor de componentes, lanzador rápido inline y centro de control para la familia termi-*"
  homepage "https://github.com/marcelopcx/termi-os"
  url "https://github.com/marcelopcx/termi-os/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "2379101aac582da811c301e5a4470f05fc39df267892e46c5c63c3feadf1da62"
  license "AGPL-3.0-or-later"
  head "https://github.com/marcelopcx/termi-os.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  def caveats
    <<~EOS
      termi-os instalado. Desde aquí puedes instalar toda la familia termi-* o solo lo que necesites:

        termi-os status               # Ver los 8 componentes
        termi-os install all          # Instalar toda la familia en ~/.local/bin
        termi-os install files api db # Instalar solo las herramientas elegidas

      Asegúrate de tener ~/.local/bin en tu PATH:
        export PATH="$HOME/.local/bin:$PATH"
    EOS
  end

  test do
    assert_match "termi-os", shell_output("#{bin}/termi-os --version")
  end
end
