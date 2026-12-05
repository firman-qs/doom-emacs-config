# Doom Emacs Config

My Doom Emacs setup for coding, writing Typst, and reading PDFs. It uses Evil keybindings, IDO for minibuffer completion, and Corfu with Orderless for in-buffer completion.

![Doom Emacs with Rust source, a dark PDF, and a terminal side by side](assets/screenshot.png)

## Install

1. Install [Doom Emacs](https://github.com/doomemacs/doomemacs). This config was tested with graphical Emacs 30.2 on Linux.
2. Back up any existing `~/.config/doom` directory, then clone this repository into that path.
3. Install JetBrainsMono Nerd Font, ripgrep (`rg`), and the native PDF build dependencies. See the [EMuReader build instructions](https://codeberg.org/MonadicSheep/emureader) and the [PDF Tools prerequisites](https://github.com/vedang/pdf-tools#installation). The EMuReader build also checks for a MuPDF SDK under `${XDG_DATA_HOME:-~/.local/share}/emureader/mupdf-sdk`.
4. Run `~/.config/emacs/bin/doom sync` and start Emacs.

## What’s included

- **Appearance.** Vivendi Focus Mono is the default theme. The custom modeline uses Spacemacs-inspired wave separators and shows Evil state, project and Git information, and diagnostics when there is room.
- **Search.** Run `M-x projectile-ripgrep` in a project. Use `C-j` and `C-k` to cycle IDO matches.
- **Typst.** Install the Typst CLI and Tinymist. In Emacs, run `M-x typst-ts-mc-install-grammar` to install the Tree-sitter grammar. Typst uses two-space indentation and formats on save when Tinymist advertises document formatting. Local leader keys `c`, `v`, and `p` compile, open the PDF, and toggle the live preview.
- **Julia.** The optional shared language-server setup looks for Juliaup with Julia 1.12, Mason’s `julia-lsp`, and the `julials-julia` wrapper from my local Neovim config. It reuses the Neovim sysimage cache when available. The REPL runs ordinary Julia in the current project.
- **PDFs.** EMuReader is the default. In a PDF, use `C-c C-r` to switch between EMuReader and continuous PDF Tools scrolling. Use `M-x emureader-dark-mode` or `M-x pdf-view-midnight-minor-mode` to toggle dark reading in the current viewer.

## Credits

- Editor configuration framework and base themes. [Doom Emacs](https://github.com/doomemacs/doomemacs) · [Modus Themes by Protesilaos Stavrou](https://protesilaos.com/emacs/modus-themes)
- Modeline design inspiration. [Spacemacs](https://www.spacemacs.org/) · [Spaceline](https://github.com/TheBB/spaceline)
- PDF and Typst integrations. [EMuReader](https://codeberg.org/MonadicSheep/emureader) · [PDF Tools](https://github.com/vedang/pdf-tools) · [typst-ts-mode](https://github.com/emacsmirror/typst-ts-mode) · [Tinymist](https://github.com/Myriad-Dreamin/tinymist)
- Configured typeface. [JetBrains Mono Nerd Font](https://www.nerdfonts.com/)
