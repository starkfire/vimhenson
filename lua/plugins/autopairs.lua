return {
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = function()
            local npairs = require("nvim-autopairs")
            local Rule = require("nvim-autopairs.rule")
            local cond = require("nvim-autopairs.conds")

            npairs.setup({
                check_ts = true
            })

            -- - `<` will pair only for generics (in Rust/TypeScript)
            npairs.add_rule(
                Rule("<", ">", { "typescript", "rust" })
                    :with_pair(cond.before_regex("%w"))
                    :with_move(function(opts)
                        return opts.char == ">"
                    end)
            )
        end
    },
    {
        "windwp/nvim-ts-autotag",
        event = { "BufReadPre", "BufNewFile" },
        opts = {}
    },
}
