# Contributing to Mourning Bloom

Thank you for your interest in contributing.

---

## Ways to contribute

- Report bugs via [Issues](../../issues)
- Suggest new plugin integrations
- Improve highlight group coverage
- Fix incorrect or missing colors
- Improve documentation

---

## Development setup

```bash
git clone https://github.com/leonardopompeu/mourning-bloom.nvim
cd mourning-bloom.nvim
```

To test locally with lazy.nvim, point `dir` to your local clone:

```lua
{
  dir = "~/path/to/mourning-bloom.nvim",
  name = "mourning-bloom",
  lazy = false,
  priority = 1000,
  config = function()
    require("mourning_bloom").setup()
    vim.cmd.colorscheme("mourning-bloom")
  end,
}
```

---

## Adding plugin support

1. Open `lua/mourning_bloom/theme.lua`
2. Add a clearly separated block for the plugin using the existing color variables from `palette.lua`
3. Use only colors already defined in the palette — do not hardcode hex values in `theme.lua`
4. Open a PR with the plugin name in the title

---

## Code style

- Tabs for indentation (matching the existing codebase)
- Keep highlight groups grouped by category with comment headers
- Use `vim.tbl_extend("force", ...)` for style-overridable groups

---

## Commit messages

Use short, imperative messages:

```
add: blink.cmp highlight groups
fix: search highlight contrast
improve: telescope border colors
```

---

## Pull request checklist

- [ ] Tested in Neovim 0.9+
- [ ] No hardcoded hex values in theme.lua
- [ ] Colors match the Mourning Bloom palette
- [ ] PR description explains what changed and why

---

Stay haunted. Keep blooming.
