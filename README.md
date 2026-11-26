# Typst Package Dev Kit
<img width="96" alt="{t}" src="icon.png" align="right"/>

[![VS Marketplace](https://vsmarketplacebadges.dev/version-short/munr0.typst-pkg-dev.svg?color=007ACC&style=flat-square)](https://marketplace.visualstudio.com/items?itemName=munr0.typst-pkg-dev)
[![Installs](https://vsmarketplacebadges.dev/installs-short/munr0.typst-pkg-dev.svg?color=007ACC&style=flat-square)](https://marketplace.visualstudio.com/items?itemName=munr0.typst-pkg-dev)
[![Open VSX](https://img.shields.io/open-vsx/v/munr0/typst-pkg-dev?label=Open%20VSX&color=A60EE5&style=flat-square)](https://open-vsx.org/extension/munr0/typst-pkg-dev)
[![Downloads](https://img.shields.io/open-vsx/dt/munr0/typst-pkg-dev?label=downloads&color=A60EE5&style=flat-square)](https://open-vsx.org/extension/munr0/typst-pkg-dev)

An extension pack for developing [Typst Universe](https://typst.app/universe/) packages, designed for use with the [typst-community package template](https://github.com/typst-community/typst-package-template).

## Included

| Extension | Role |
| --- | --- |
| [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) | Typst language server, preview, and typstyle formatting |
| [Just](https://marketplace.visualstudio.com/items?itemName=nefrob.vscode-just-syntax) | `justfile` highlighting and formatting; run recipes from the Command Palette |
| [Even Better TOML](https://marketplace.visualstudio.com/items?itemName=tamasfe.even-better-toml) | `typst.toml` and `Cargo.toml` |
| [rust-analyzer](https://marketplace.visualstudio.com/items?itemName=rust-lang.rust-analyzer) | Rust for WASM plugins |

## Requirements

The Just extension needs `just`, optionally [just-lsp](https://github.com/terror/just-lsp). rust-analyzer needs a Rust toolchain.

### Linux

```sh
curl -sSf https://sh.rustup.rs | sh  # rust-analyzer
cargo install --locked just          # needs a C linker
cargo install --locked just-lsp      # optional
```

### Windows

```powershell
winget install Casey.Just
winget install Rustlang.Rustup       # rust-analyzer
cargo install --locked just-lsp      # optional, needs C++ build tools
```

### macOS

```sh
brew install just
brew install just-lsp                # optional
curl -sSf https://sh.rustup.rs | sh  # rust-analyzer
```

## Recommended workspace settings

Tinymist formats with an included copy of [typstyle](https://github.com/typstyle-rs/typstyle). Add this to your package repo's `.vscode/settings.json` to format on save:

```json
{
  "[typst]": {
    "editor.formatOnSave": true
  }
}
```
