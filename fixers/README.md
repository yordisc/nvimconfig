# 🚀 Neovim IDE - DevOps & Fullstack Edition

![Neovim](https://img.shields.io/badge/Neovim-v0.9+-57A143?style=for-the-badge&logo=neovim&logoColor=white)
![Lua](https://img.shields.io/badge/Lua-Config-blue?style=for-the-badge&logo=lua&logoColor=white)
![DevOps](https://img.shields.io/badge/DevOps-Ready-orange?style=for-the-badge&logo=terraform&logoColor=white)

Una configuración de Neovim **modular, ligera y rápida**, diseñada específicamente para hardware modesto (4GB RAM) pero con potencia industrial. Optimizada para flujos de trabajo en **Windows** (con soporte Git Bash) y **Linux**.

## ✨ Características Principales

* **⚡ Rendimiento:** Carga perezosa (Lazy-loading) de plugins para un inicio instantáneo.
* **🧠 Inteligencia Artificial:** Integración gratuita con **Codeium** para autocompletado inteligente.
* **🎨 UI Moderna:** Tema **Monokai Pro**, iconos Nerd Fonts, dashboard de inicio y pestañas estilo VS Code.
* **🛠️ DevOps Suite:** Soporte nativo para **Terraform, Ansible, Docker, Jenkins (Groovy) y SQL**.
* **🔧 Fullstack Ready:** LSP y formateo configurado para PHP (Laravel), JS/TS (React), Python, Go, Rust, etc.
* **🧪 Testing:** Interfaz visual para correr tests (Jest/PHPUnit) sin salir del editor.
* **🐧 Linux-like:** Terminal integrada configurada para usar Git Bash en Windows.

## 📂 Estructura del Proyecto

La configuración es modular para facilitar el mantenimiento:

```text
📂 nvim
├── 📄 init.lua              # Archivo de arranque (Bootstrap)
├── 📂 lua
│   ├── 📂 config            # Configuraciones base
│   │   ├── 📄 options.lua   # Opciones (Tabs, Shell, Encoding)
│   │   ├── 📄 keymaps.lua   # Atajos de teclado globales
│   │   └── 📄 autocmds.lua  # Eventos automáticos
│   └── 📂 plugins           # Gestión de paquetes (Lazy.nvim)
│       ├── 📄 init.lua      # Plugins Core (Telescope, Codeium)
│       ├── 📄 ui.lua        # Apariencia (Neo-tree, Lualine, Colorscheme)
│       ├── 📄 coding.lua    # Lenguajes (LSP, Treesitter, Conform)
│       ├── 📄 testing.lua   # Tests Unitarios (Neotest)
│       └── 📄 utils.lua     # Herramientas (Terminal, Markdown, SQL)