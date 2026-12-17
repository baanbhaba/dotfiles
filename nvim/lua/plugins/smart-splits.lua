return {
    {
        "mrjones2014/smart-splits.nvim",
        lazy = false,
        dependencies = {
            {
                "smart-splits-nvim/backend-kitty",
                main = "smart-splits-backend-kitty",
            },
        },
        config = function()
            local smart_splits = require("smart-splits")
            smart_splits.setup({
                resize = {
                    amount = 3,
                },
                mux = {
                    backend = "smart-splits-backend-kitty",
                },
            })

            local map = vim.keymap.set
            -- Navigate across Neovim & Kitty splits
            map("n", "<C-h>", smart_splits.move_cursor_left, { desc = "Move to left split" })
            map("n", "<C-j>", smart_splits.move_cursor_down, { desc = "Move to down split" })
            map("n", "<C-k>", smart_splits.move_cursor_up, { desc = "Move to up split" })
            map("n", "<C-l>", smart_splits.move_cursor_right, { desc = "Move to right split" })

            -- Resize across Neovim & Kitty splits
            map("n", "<A-h>", smart_splits.resize_left, { desc = "Resize split left" })
            map("n", "<A-j>", smart_splits.resize_down, { desc = "Resize split down" })
            map("n", "<A-k>", smart_splits.resize_up, { desc = "Resize split up" })
            map("n", "<A-l>", smart_splits.resize_right, { desc = "Resize split right" })
        end,
    },
}
