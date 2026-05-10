local config = require("mourning_bloom.config")
local theme = require("mourning_bloom.theme")

local M = {}

function M.setup(opts)
	config.setup(opts)
end

function M.load()
	theme.apply()
end

return M
