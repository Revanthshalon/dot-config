return {
	"lucaSartore/fastspell.nvim",
	-- automatically run the installation script on windows and linux)
	-- if this doesn't work for some reason, you can
	build = function()
		local base_path = vim.fn.stdpath("data") .. "/lazy/fastspell.nvim"
		local cmd = base_path .. "/lua/scripts/install." .. (vim.fn.has("win32") and "cmd" or "sh")
		vim.system({ cmd })
	end,

	config = function()
		local fastspell = require("fastspell")
		--
		-- Extensible helper to resolve the config path
		-- This prioritizes the workspace, then falls back to global
		local function get_cspell_path()
			local cwd = vim.fn.getcwd()
			local local_config = cwd .. "/cspell.json"
			local global_config = vim.fn.stdpath("config") .. "/cspell.json"

			if vim.fn.filereadable(local_config) == 1 then
				-- Optional: Notify user which config is loaded (useful for debugging)
				-- vim.notify("FastSpell: Loaded local config from " .. cwd)
				return local_config
			end

			return global_config
		end
		-- you can configure cspell like this
		fastspell.setup({
			cspell_json_file_path = get_cspell_path(),
		}) -- call setup to initialize fastspell

		-- decide when to run the spell checking (see :help events for full list)
		vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI", "BufEnter", "WinScrolled" }, {
			callback = function(_)
				-- decide the area in your buffer that will be checked. This is the default configuration,
				-- and look for spelling mistakes ONLY in the lines of the bugger that are currently displayed
				-- for more advanced configurations see the section bellow
				local first_line = vim.fn.line("w0") - 1
				local last_line = vim.fn.line("w$")
				fastspell.sendSpellCheckRequest(first_line, last_line)
			end,
		})
	end,
}
