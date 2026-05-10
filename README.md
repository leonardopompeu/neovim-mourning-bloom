# mourning-bloom.nvim

> A cute creepy dark theme for Neovim inspired by Dracula.
> Muted pink. Haunted purple. Jade aqua instead of cyan.

---

![Neovim](https://img.shields.io/badge/Neovim-0.9+-57A143?style=for-the-badge&logo=neovim)
![Lua](https://img.shields.io/badge/Built%20with-Lua-000080?style=for-the-badge&logo=lua)
![License](https://img.shields.io/badge/license-MIT-pink?style=for-the-badge)

---

## About

**Mourning Bloom** means "flower of mourning" — a theme that is dark, delicate and slightly haunted.

It keeps the classic Dracula dark base while replacing the vibrant cyan with a deeper **jade aqua**, using a muted **closed pink** as the primary accent for borders, selections, active tabs and cursors.

Designed for:

- Dark backgrounds without pure black aggression
- Soft pink-tinted foreground instead of harsh white
- High contrast that does not strain the eyes
- A cute aesthetic with a creepy undertone

Because elegant code deserves an elegant theme.

---

## Palette

| Name | Hex | Usage |
|---|---|---|
| `bg` | `#282A36` | Background |
| `bg_dark` | `#21222C` | Background dark |
| `bg_soft` | `#343746` | Surface / CursorLine |
| `bg_float` | `#2F3140` | Floats / Popups |
| `fg` | `#F8F8F2` | Foreground |
| `fg_soft` | `#D7D2DC` | Foreground soft |
| `muted` | `#9A8FA6` | Muted text |
| `comment` | `#746C82` | Comments |
| `pink` | `#D56199` | Primary accent |
| `pink_soft` | `#E08AB2` | Functions, operators |
| `pink_dark` | `#B84E82` | Scrollbar thumb |
| `purple` | `#BD93F9` | Constants, preprocessor |
| `purple_soft` | `#D6ACFF` | Numbers, booleans |
| `purple_dark` | `#8E6BC8` | Type builtins |
| `jade` | `#5FC7A4` | Types, directories |
| `jade_soft` | `#7ED9BA` | Properties, fields |
| `jade_dark` | `#3E9F82` | Storage class |
| `red` | `#FF5C77` | Errors |
| `orange` | `#FFB86C` | Warnings |
| `yellow` | `#F1DA7A` | TODOs |
| `green` | `#7DDA8A` | Strings |

---

## Installation

### lazy.nvim

```lua
{
  "leonardopompeu/mourning-bloom.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("mourning_bloom").setup({
      transparent = false,
    })
    vim.cmd.colorscheme("mourning-bloom")
  end,
}
```

### packer.nvim

```lua
use {
  "leonardopompeu/mourning-bloom.nvim",
  config = function()
    require("mourning_bloom").setup()
    vim.cmd.colorscheme("mourning-bloom")
  end,
}
```

Then run `:Lazy sync` or `:PackerSync`.

---

## Configuration

```lua
require("mourning_bloom").setup({
  transparent = false,

  styles = {
    comments  = { italic = true },
    keywords  = { italic = true },
    functions = { bold = false },
    strings   = {},
    variables = {},
  },
})
```

### Options

| Option | Default | Description |
|---|---|---|
| `transparent` | `false` | Remove background color |
| `styles.comments` | `{ italic = true }` | Comment style |
| `styles.keywords` | `{ italic = true }` | Keyword style |
| `styles.functions` | `{ bold = false }` | Function style |
| `styles.strings` | `{}` | String style |
| `styles.variables` | `{}` | Variable style |

---

## Plugin support

- Tree-sitter
- LSP diagnostics
- Telescope
- Neo-tree / Nvim-tree
- WhichKey
- Lazy.nvim
- Blink.cmp / nvim-cmp
- GitSigns
- Diff

---

## Recommended setup

- Enable `termguicolors`
- Use a Nerd Font (JetBrainsMono Nerd Font recommended)
- Kitty / WezTerm / Alacritty
- Pair with the Mourning Bloom Kitty and Tmux themes

---

## License

MIT

---

## Contributing

Pull requests are welcome.
See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

Stay haunted. Keep blooming.

Made with love by **Leozin**
