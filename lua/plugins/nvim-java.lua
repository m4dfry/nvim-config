-- nvim-java registers the jdtls config (cmd, root_dir, bundles, JDK) via vim.lsp.config;
-- the settings below are merged on top of it.
require("java").setup()

vim.lsp.config("jdtls", {
	settings = {
		java = {
			-- Fetch library sources so hover/completion show Javadoc for dependencies
			maven = { downloadSources = true },
			eclipse = { downloadSources = true },
			-- Decompile classes that have no sources available
			contentProvider = { preferred = "fernflower" },
			signatureHelp = { enabled = true, description = { enabled = true } },
			references = { includeDecompiledSources = true },
			implementationsCodeLens = { enabled = true },
			referencesCodeLens = { enabled = true },
			inlayHints = { parameterNames = { enabled = "literals" } },
			completion = {
				favoriteStaticMembers = {
					"org.junit.jupiter.api.Assertions.*",
					"org.mockito.Mockito.*",
				},
			},
			sources = { organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 } },
		},
	},
})

vim.lsp.enable("jdtls")

-- nvim-java v4 documents these commands but no longer registers them (plugin/java.lua),
-- so create them from its API modules. Names follow the README.
local function java_commands(module, names)
	for cmd, fn in pairs(names) do
		vim.api.nvim_create_user_command(cmd, function()
			require(module)[fn]()
		end, { range = true })
	end
end

java_commands("java-refactor.api.build", {
	JavaBuildBuildWorkspace = "build_workspace",
	JavaBuildCleanWorkspace = "clean_workspace", -- deletes the jdtls workspace cache and restarts jdtls
})

java_commands("java-refactor.api.refactor", {
	JavaRefactorExtractVariable = "extract_variable",
	JavaRefactorExtractVariableAllOccurrence = "extract_variable_all_occurrence",
	JavaRefactorExtractConstant = "extract_constant",
	JavaRefactorExtractMethod = "extract_method",
	JavaRefactorExtractField = "extract_field",
})
