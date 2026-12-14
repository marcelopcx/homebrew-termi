# Homebrew Tap para la familia `termi-*`

Tap oficial de Homebrew para instalar **[termi-os](https://github.com/marcelopcx/termi-os)** y desde ahí gestionar toda la familia de herramientas de terminal `termi-*`.

## Instalación

```bash
brew install marcelopcx/termi/termi-os
```

O añadiendo el tap primero:

```bash
brew tap marcelopcx/termi
brew install termi-os
```

## Instalar el resto de la familia `termi-*`

Una vez instalado `termi-os`, instala todas las herramientas o solo las que necesites:

```bash
termi-os status                  # Ver estado de los 8 componentes
termi-os install all             # Instalar toda la familia termi-*
termi-os install files api db    # Instalar solo los componentes elegidos
termi-os update                  # Actualizar todos los componentes instalados
```

Consulta el catálogo completo en [marcelopcx/termi-os](https://github.com/marcelopcx/termi-os).
