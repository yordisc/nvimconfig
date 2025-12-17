# ⌨️ Hoja de Trucos: Mis Atajos de Neovim

> **Tecla Líder (`<leader>`)** = `Espacio` (Spacebar)

---

## 🧭 1. Navegación y Archivos (Lo básico)

| Atajo | Acción | Descripción |
| :--- | :--- | :--- |
| **`<C-b>`** | **Explorador** | Abrir/Cerrar el árbol de archivos lateral (Neo-tree) |
| `<leader>ff` | Buscar Archivo | Busca por nombre de archivo (Telescope) |
| `<leader>fg` | Buscar Texto | Busca texto dentro de todos los archivos (Grep) |
| `<leader>n` | **Nuevo** | Crea un archivo nuevo vacío ("Untitled") |
| `<leader>x` | **Cerrar** | Cierra la pestaña/buffer actual |
| `Tab` | Siguiente | Ir a la pestaña de la derecha |
| `S-Tab` | Anterior | Ir a la pestaña de la izquierda (`Shift + Tab`) |

---

## 🤖 2. Inteligencia Artificial (Codeium)

| Atajo | Acción | Descripción |
| :--- | :--- | :--- |
| **`<C-g>`** | **Aceptar** | Acepta la sugerencia gris fantasma (`Ctrl + g`) |
| `<Alt-]>` | Siguiente | Ver la siguiente alternativa de la IA |
| `<Alt-[>` | Anterior | Ver la alternativa anterior |
| `<C-x>` | Cancelar | Borrar la sugerencia actual |

---

## 👨‍💻 3. Edición y Código

| Atajo | Acción | Descripción |
| :--- | :--- | :--- |
| **`<Alt-Shift-f>`**| **Formatear** | Formatea el archivo (Estilo VS Code) con Prettier/Black/etc. |
| `<C-/>` | Comentar | Comenta o descomenta la línea actual |
| `gd` | Definición | Ir a donde se definió la función/variable bajo el cursor |
| `K` | Info | Ver documentación flotante (Hover) |
| `gx` | Abrir Link | Abre URL, imagen o archivo bajo el cursor en Windows |

---

## 🐛 4. Gestión de Errores (Debugging)

| Atajo | Acción | Descripción |
| :--- | :--- | :--- |
| **`<leader>ce`** | **Copiar Error** | **¡Exclusivo!** Copia el error de la línea al portapapeles (para IA) |
| `<leader>e` | Ver Error | Muestra el mensaje de error completo en ventana flotante |
| `]e` | Sig. Error | Salta al siguiente error en el archivo |
| `[e` | Ant. Error | Salta al error anterior |

---

## 🚀 5. DevOps y Terminales

| Atajo | Acción | Descripción |
| :--- | :--- | :--- |
| **`<leader>gg`** | **Git** | Abre **LazyGit** en una ventana flotante |
| **`<leader>dd`** | **Docker** | Abre **LazyDocker** en una ventana flotante |
| `<leader>tt` | Test Actual | Ejecuta el test unitario bajo el cursor (Jest/PHPUnit) |
| `<leader>tf` | Test Archivo | Ejecuta todos los tests del archivo actual |
| `<leader>to` | Output Test | Abre la ventana con el resultado del test |
| `<Esc><Esc>` | Salir Term | Sale del modo "escribir" en la terminal integrada |

---

## 🗄️ 6. Bases de Datos y Markdown (Comandos)

Estos se escriben en la barra de comandos (`:`):

* `:DBUI` -> Abrir interfaz gráfica de SQL.
* `:MarkdownPreview` -> Abrir vista previa en navegador.
* `:Mason` -> Instalar lenguajes/herramientas nuevas.
* `:Lazy` -> Ver estado de los plugins.