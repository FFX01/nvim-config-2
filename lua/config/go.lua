vim.api.nvim_create_auto_cmd("go", {
    pattern = {"go"},
    callback = function() vim.treesitter.start() end,
}

