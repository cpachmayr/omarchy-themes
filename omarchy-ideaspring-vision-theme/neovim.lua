return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#101510", -- Default background
                base01 = "#7d8d7d", -- Lighter background (status bars)
                base02 = "#101510", -- Selection background
                base03 = "#7d8d7d", -- Comments, invisibles
                base04 = "#E9E2CE", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#E9E2CE", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#d18d57", -- Variables, errors, red
                base09 = "#e8be9c", -- Integers, constants, orange
                base0A = "#CFC7B3", -- Classes, types, yellow
                base0B = "#BAC1BC", -- Strings, green
                base0C = "#a2c9d2", -- Support, regex, cyan
                base0D = "#97b0bf", -- Functions, keywords, blue
                base0E = "#deae87", -- Keywords, storage, magenta
                base0F = "#f3f1eb", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
