local config = require("mourning_bloom.config")
local palette = require("mourning_bloom.palette")

local M = {}

local function hl(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

function M.apply()
	local opts = config.options
	local c = palette.colors

	vim.o.termguicolors = true
	vim.o.background = "dark"

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end
	vim.g.colors_name = "mourning-bloom"

	local bg = opts.transparent and "NONE" or c.bg
	local bg_dark = opts.transparent and "NONE" or c.bg_dark
	local bg_soft = opts.transparent and "NONE" or c.bg_soft
	local bg_float = opts.transparent and "NONE" or c.bg_float

	-- ============================================================
	-- Editor
	-- ============================================================

	hl("Normal", { fg = c.fg, bg = bg })
	hl("NormalNC", { fg = c.fg_soft, bg = bg })
	hl("NormalFloat", { fg = c.fg, bg = bg_float })
	hl("FloatBorder", { fg = c.pink, bg = bg_float })

	hl("Cursor", { fg = c.bg, bg = c.pink })
	hl("CursorLine", { bg = bg_soft })
	hl("CursorColumn", { bg = bg_soft })

	hl("Visual", { fg = c.bg, bg = c.pink })
	hl("Search", { fg = c.bg, bg = c.jade })
	hl("IncSearch", { fg = c.bg, bg = c.pink })
	hl("MatchParen", { fg = c.pink, bold = true })

	hl("LineNr", { fg = c.comment })
	hl("CursorLineNr", { fg = c.pink, bold = true })

	hl("SignColumn", { fg = c.fg, bg = bg })
	hl("ColorColumn", { bg = bg_soft })

	hl("VertSplit", { fg = bg_soft })
	hl("WinSeparator", { fg = bg_soft })

	hl("EndOfBuffer", { fg = bg })
	hl("Whitespace", { fg = bg_soft })
	hl("NonText", { fg = bg_soft })

	-- ============================================================
	-- Syntax
	-- ============================================================

	hl("Comment", vim.tbl_extend("force", { fg = c.comment }, opts.styles.comments or {}))

	hl("Constant", { fg = c.purple })
	hl("String", vim.tbl_extend("force", { fg = c.green }, opts.styles.strings or {}))
	hl("Character", { fg = c.green })
	hl("Number", { fg = c.purple_soft })
	hl("Boolean", { fg = c.purple_soft })
	hl("Float", { fg = c.purple_soft })

	hl("Identifier", vim.tbl_extend("force", { fg = c.fg }, opts.styles.variables or {}))
	hl("Function", vim.tbl_extend("force", { fg = c.pink_soft }, opts.styles.functions or {}))

	hl("Statement", { fg = c.pink })
	hl("Conditional", { fg = c.pink })
	hl("Repeat", { fg = c.pink })
	hl("Label", { fg = c.pink })
	hl("Operator", { fg = c.pink_soft })
	hl("Keyword", vim.tbl_extend("force", { fg = c.pink }, opts.styles.keywords or {}))
	hl("Exception", { fg = c.red })

	hl("PreProc", { fg = c.purple })
	hl("Include", { fg = c.purple })
	hl("Define", { fg = c.purple })
	hl("Macro", { fg = c.purple })
	hl("PreCondit", { fg = c.purple })

	hl("Type", { fg = c.jade })
	hl("StorageClass", { fg = c.jade_dark })
	hl("Structure", { fg = c.jade })
	hl("Typedef", { fg = c.jade })

	hl("Special", { fg = c.jade_soft })
	hl("SpecialChar", { fg = c.jade_soft })
	hl("Tag", { fg = c.pink })
	hl("Delimiter", { fg = c.muted })
	hl("SpecialComment", { fg = c.comment, italic = true })
	hl("Debug", { fg = c.orange })

	hl("Underlined", { fg = c.jade, underline = true })
	hl("Ignore", { fg = c.muted })
	hl("Error", { fg = c.red })
	hl("Todo", { fg = c.yellow, bg = bg_soft, bold = true })

	-- ============================================================
	-- UI
	-- ============================================================

	hl("StatusLine", { fg = c.fg, bg = bg_soft })
	hl("StatusLineNC", { fg = c.muted, bg = bg_dark })

	hl("TabLine", { fg = c.muted, bg = bg_dark })
	hl("TabLineSel", { fg = c.bg, bg = c.pink, bold = true })
	hl("TabLineFill", { bg = bg_dark })

	hl("Pmenu", { fg = c.fg, bg = bg_soft })
	hl("PmenuSel", { fg = c.bg, bg = c.pink, bold = true })
	hl("PmenuSbar", { bg = bg_dark })
	hl("PmenuThumb", { bg = c.pink_dark })

	hl("WildMenu", { fg = c.bg, bg = c.pink })

	hl("Directory", { fg = c.jade })
	hl("Title", { fg = c.pink, bold = true })

	hl("Question", { fg = c.jade })
	hl("MoreMsg", { fg = c.jade })
	hl("ModeMsg", { fg = c.pink })
	hl("ErrorMsg", { fg = c.red, bold = true })
	hl("WarningMsg", { fg = c.orange, bold = true })

	-- ============================================================
	-- Diff / Git
	-- ============================================================

	hl("DiffAdd", { bg = bg_soft, fg = c.jade })
	hl("DiffChange", { bg = bg_soft, fg = c.purple })
	hl("DiffDelete", { bg = bg_soft, fg = c.red })
	hl("DiffText", { bg = bg_soft, fg = c.pink, bold = true })

	-- ============================================================
	-- Diagnostics
	-- ============================================================

	hl("DiagnosticError", { fg = c.red })
	hl("DiagnosticWarn", { fg = c.orange })
	hl("DiagnosticInfo", { fg = c.jade })
	hl("DiagnosticHint", { fg = c.purple_soft })
	hl("DiagnosticOk", { fg = c.green })

	hl("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
	hl("DiagnosticUnderlineWarn", { sp = c.orange, undercurl = true })
	hl("DiagnosticUnderlineInfo", { sp = c.jade, undercurl = true })
	hl("DiagnosticUnderlineHint", { sp = c.purple_soft, undercurl = true })

	-- ============================================================
	-- GitSigns
	-- ============================================================

	hl("GitSignsAdd", { fg = c.jade })
	hl("GitSignsChange", { fg = c.purple })
	hl("GitSignsDelete", { fg = c.red })

	-- ============================================================
	-- Tree-sitter
	-- ============================================================

	hl("@variable", vim.tbl_extend("force", { fg = c.fg }, opts.styles.variables or {}))
	hl("@variable.builtin", { fg = c.purple_soft, italic = true })

	hl("@constant", { fg = c.purple })
	hl("@constant.builtin", { fg = c.purple_soft })
	hl("@constant.macro", { fg = c.purple })

	hl("@string", vim.tbl_extend("force", { fg = c.green }, opts.styles.strings or {}))
	hl("@string.escape", { fg = c.jade_soft })
	hl("@string.special", { fg = c.jade_soft })

	hl("@character", { fg = c.green })
	hl("@number", { fg = c.purple_soft })
	hl("@boolean", { fg = c.purple_soft })
	hl("@float", { fg = c.purple_soft })

	hl("@function", vim.tbl_extend("force", { fg = c.pink_soft }, opts.styles.functions or {}))
	hl("@function.builtin", { fg = c.pink })
	hl("@function.call", { fg = c.pink_soft })
	hl("@method", { fg = c.pink_soft })
	hl("@method.call", { fg = c.pink_soft })
	hl("@constructor", { fg = c.jade })

	hl("@keyword", vim.tbl_extend("force", { fg = c.pink }, opts.styles.keywords or {}))
	hl("@keyword.function", { fg = c.pink })
	hl("@keyword.return", { fg = c.pink_dark, italic = true })
	hl("@keyword.operator", { fg = c.pink })

	hl("@conditional", { fg = c.pink })
	hl("@repeat", { fg = c.pink })
	hl("@label", { fg = c.pink })

	hl("@operator", { fg = c.pink_soft })
	hl("@exception", { fg = c.red })

	hl("@type", { fg = c.jade })
	hl("@type.builtin", { fg = c.jade_dark })
	hl("@type.definition", { fg = c.jade })

	hl("@property", { fg = c.jade_soft })
	hl("@field", { fg = c.jade_soft })
	hl("@parameter", { fg = c.fg_soft })

	hl("@punctuation.delimiter", { fg = c.muted })
	hl("@punctuation.bracket", { fg = c.muted })
	hl("@punctuation.special", { fg = c.pink_soft })

	hl("@comment", vim.tbl_extend("force", { fg = c.comment }, opts.styles.comments or {}))

	hl("@tag", { fg = c.pink })
	hl("@tag.attribute", { fg = c.jade_soft })
	hl("@tag.delimiter", { fg = c.muted })

	-- ============================================================
	-- Telescope
	-- ============================================================

	hl("TelescopeNormal", { fg = c.fg, bg = bg_float })
	hl("TelescopeBorder", { fg = c.pink, bg = bg_float })
	hl("TelescopePromptNormal", { fg = c.fg, bg = bg_soft })
	hl("TelescopePromptBorder", { fg = c.pink, bg = bg_soft })
	hl("TelescopePromptTitle", { fg = c.bg, bg = c.pink, bold = true })
	hl("TelescopePreviewTitle", { fg = c.bg, bg = c.purple, bold = true })
	hl("TelescopeResultsTitle", { fg = c.bg, bg = c.jade, bold = true })
	hl("TelescopeSelection", { fg = c.fg, bg = bg_soft })
	hl("TelescopeMatching", { fg = c.pink, bold = true })

	-- ============================================================
	-- Neo-tree / Nvim-tree
	-- ============================================================

	hl("NvimTreeNormal", { fg = c.fg, bg = bg_dark })
	hl("NvimTreeFolderName", { fg = c.jade })
	hl("NvimTreeOpenedFolderName", { fg = c.pink, bold = true })
	hl("NvimTreeRootFolder", { fg = c.pink, bold = true })
	hl("NvimTreeGitDirty", { fg = c.orange })
	hl("NvimTreeGitNew", { fg = c.jade })
	hl("NvimTreeGitDeleted", { fg = c.red })

	hl("NeoTreeNormal", { fg = c.fg, bg = bg_dark })
	hl("NeoTreeDirectoryName", { fg = c.jade })
	hl("NeoTreeDirectoryIcon", { fg = c.jade })
	hl("NeoTreeRootName", { fg = c.pink, bold = true })
	hl("NeoTreeGitModified", { fg = c.orange })
	hl("NeoTreeGitAdded", { fg = c.jade })
	hl("NeoTreeGitDeleted", { fg = c.red })

	-- ============================================================
	-- WhichKey
	-- ============================================================

	hl("WhichKey", { fg = c.pink })
	hl("WhichKeyGroup", { fg = c.jade })
	hl("WhichKeyDesc", { fg = c.fg })
	hl("WhichKeySeparator", { fg = c.muted })
	hl("WhichKeyFloat", { bg = bg_float })
	hl("WhichKeyBorder", { fg = c.pink, bg = bg_float })

	-- ============================================================
	-- Lazy.nvim
	-- ============================================================

	hl("LazyNormal", { fg = c.fg, bg = bg_float })
	hl("LazyBorder", { fg = c.pink, bg = bg_float })
	hl("LazyH1", { fg = c.bg, bg = c.pink, bold = true })
	hl("LazyButton", { fg = c.fg, bg = bg_soft })
	hl("LazyButtonActive", { fg = c.bg, bg = c.pink, bold = true })

	-- ============================================================
	-- Blink / nvim-cmp
	-- ============================================================

	hl("BlinkCmpMenu", { fg = c.fg, bg = bg_float })
	hl("BlinkCmpMenuBorder", { fg = c.pink, bg = bg_float })
	hl("BlinkCmpMenuSelection", { fg = c.bg, bg = c.pink })
	hl("BlinkCmpLabel", { fg = c.fg })
	hl("BlinkCmpLabelMatch", { fg = c.pink, bold = true })
	hl("BlinkCmpKind", { fg = c.jade })
	hl("BlinkCmpKindFunction", { fg = c.pink_soft })
	hl("BlinkCmpKindMethod", { fg = c.pink_soft })
	hl("BlinkCmpKindVariable", { fg = c.fg })
	hl("BlinkCmpKindField", { fg = c.jade_soft })
	hl("BlinkCmpKindKeyword", { fg = c.pink })
	hl("BlinkCmpKindClass", { fg = c.jade })
	hl("BlinkCmpKindInterface", { fg = c.jade })
	hl("BlinkCmpKindModule", { fg = c.purple })
	hl("BlinkCmpKindConstant", { fg = c.purple })
	hl("BlinkCmpKindSnippet", { fg = c.orange })
	hl("BlinkCmpKindText", { fg = c.muted })

	-- ============================================================
	-- Quickfix
	-- ============================================================

	hl("QuickFixLine", { bg = bg_soft, bold = true })
end

return M
