-- vim.notify('Test notify message', vim.log.levels.ERROR)

-- vim.print("Test", { A = 123 })
--

--[[ local group = vim.api.nvim_create_augroup('User', { clear = true })
-- { clear = true } 的作用等同於 Vimscript 中的 :autocmd!，
-- 確保每次載入時都會清除此群組中的舊定義。

vim.api.nvim_create_autocmd("BufWritePost", {
    group = group,
    pattern = "*",
    callback = function()
        local name = vim.api.nvim_buf_get_name(0)
        vim.notify('Successfully saved: ' .. name)
    end
}) ]]

local function get_file_size()
    local path = vim.fn.expand("%:p") -- make path absolute
    local fsize = vim.fn.getfsize(path)

    local units = { 'B', 'KiB', 'MiB', 'GiB', 'TiB' }
    local i = 0

    while fsize >= 1024 and i < #units - 1 do
        fsize = fsize / 1024
        i = i + 1
    end

    -- 格式化輸出，保留兩位小數 (%.2f %s)
    return string.format("%.0f %s", fsize, units[i + 1])
end


vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })

-- require('plugins.coc')

return {
    {
        'b0o/schemastore.nvim'
    },
    { import = 'plugins.theme' },
    { import = 'kickstart.plugins.gitsigns' },
    { import = 'plugins.lsp' },
    { import = 'plugins.herdr' },
    -- {
    --     'neoclide/coc.nvim',
    --     branch = 'release',
    -- },
    {
        'stevearc/conform.nvim',
        opts = {
            formatters_by_ft = {
                javascript = { 'prettier' },
                typescript = { 'prettier' },
                vue = { 'prettier' },
                json = { 'prettier' },
                markdown = { 'prettier' },
                html = { 'prettier' },
                yaml = { 'prettier' },
                python = { 'ruff_format' },
            },
            format_on_save = {
                lsp_fallback = true,
                async = false,
                timeout_ms = 500,
            }
        }
    },
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        ---@type snacks.Config
        opts = {
            bigfile = { enabled = true },
            dashboard = { enabled = false },
            explorer = { enabled = true },
            -- markdown 內的圖片與 mermaid（mermaid 需要 mmdc）。
            -- formats 清空：直接開圖檔仍交給 image.nvim，避免兩邊搶同一個 buffer。
            image = {
                enabled = true,
                formats = {},
            },
            indent = { enabled = true },
            input = { enabled = true },
            notifier = {
                enabled = true,
                timeout = 3000,
            },
            picker = {
                layout = "default", -- 或 "vertical" / "horizontal"
                -- win = {
                --     height = 20,
                --     preview = true,
                -- },
                sources = {
                    explorer = {
                        hidden = true,
                        ignored = true,
                        exclude = { ".DS_Store", ".git" },
                        layout = { preset = "default" },
                        auto_close = true,
                        jump = { close = true },
                    },
                },
            },
            -- picker = { enabled = true },
            quickfile = { enabled = true },
            scope = { enabled = true },
            scroll = {
                enabled = true,
                animate = {
                    duration = { step = 10, total = 100 },
                    easing = "linear",
                },
            },

            statuscolumn = { enabled = true },
            words = { enabled = true },
            -- styles = {
            --     wo = {
            --         colorcolumn = "",
            --         cursorcolumn = false,
            --         cursorline = false,
            --         foldmethod = "manual",
            --         list = false,
            --         number = false,
            --         relativenumber = false,
            --         sidescrolloff = 0,
            --         signcolumn = "no",
            --         spell = false,
            --         statuscolumn = "",
            --         statusline = "",
            --         winbar = "",
            --         -- winhighlight = "Normal:SnacksDashboardNormal,NormalFloat:SnacksDashboardNormal",
            --         wrap = false,
            --     },
            -- },
            -- win = {
            -- 	position = "float",
            -- 	backdrop = 10,
            -- 	height = 0.9,
            -- 	width = 0.9,
            -- 	zindex = 50,
            -- }
        },
        keys = {
            -- -- Top Pickers & Explorer
            -- { "<leader><space>", function() Snacks.picker.smart() end,                                   desc = "Smart Find Files" },
            { "<leader>,",  function() Snacks.picker.buffers() end,                  desc = "Buffers" },
            { "<leader>/",  function() Snacks.picker.grep() end,                     desc = "Grep" },

            { "<leader>:",  function() Snacks.picker.command_history() end,          desc = "Command History" },
            -- { "<leader>n",       function() Snacks.picker.notifications() end,                           desc = "Notification History" },
            { "<leader>e",  function() Snacks.explorer() end,                        desc = "File Explorer" },
            { "<leader>E",  function() Snacks.explorer({
                layout = { preset = "sidebar", preview = false },
                auto_close = false,
                enter = false,
                jump = { close = false },
            }) end, desc = "File Explorer (Sidebar)" },
            -- -- find
            { "<leader>fb", function() Snacks.picker.buffers() end,                  desc = "Buffers" },
            { "<leader>fg", function() Snacks.picker.grep() end,                     desc = "Grep" },
            {
                "<leader>ff",
                function()
                    Snacks.picker.files({
                        cmd = "rg"
                    })
                end,
                desc = "Find Files"
            },
            {
                "<leader>sf",
                function()
                    Snacks.picker.files({
                        cmd = "rg"
                    })
                end,
                desc = "Find Files"
            },

            -- { "<leader>fg", function() Snacks.picker.git_files() end,             desc = "Find Git Files" },
            { "<leader>fp", function() Snacks.picker.projects({
                -- https://github.com/folke/snacks.nvim/blob/main/docs/picker.md#projects
                patterns = { ".git", "CLAUDE.md" },
                dev = {
                    "~",
                    "~/repository",
                    "~/repository/104/",
                    "~/repository/104/k8s",
                }
            }) end,                                desc = "Projects" },
            { "<leader>fr", function() Snacks.picker.recent() end,                                  desc = "Recent" },
            { "<leader>fs", function() Snacks.picker.lsp_symbols() end,                             desc = "LSP Symbols" },
            { "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end,                   desc = "LSP Workspace Symbols" },
            { "<leader>fc", function() Snacks.picker.commands() end,                                desc = "Commands" },
            { "<leader>sc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
            -- git
            -- { "<leader>gb", function() Snacks.picker.git_branches() end,          desc = "Git Branches" },
            -- { "<leader>gl", function() Snacks.picker.git_log() end,               desc = "Git Log" },
            -- { "<leader>gL", function() Snacks.picker.git_log_line() end,          desc = "Git Log Line" },
            -- { "<leader>gs", function() Snacks.picker.git_status() end,            desc = "Git Status" },
            -- { "<leader>gS", function() Snacks.picker.git_stash() end,             desc = "Git Stash" },
            -- { "<leader>gd", function() Snacks.picker.git_diff() end,              desc = "Git Diff (Hunks)" },
            -- { "<leader>gf", function() Snacks.picker.git_log_file() end,          desc = "Git Log File" },
            -- Grep
            -- { "<leader>sb", function() Snacks.picker.lines() end,                 desc = "Buffer Lines" },
            -- { "<leader>sB", function() Snacks.picker.grep_buffers() end,          desc = "Grep Open Buffers" },
            -- { "<leader>sg", function() Snacks.picker.grep() end,                  desc = "Grep" },
            -- { "<leader>sw", function() Snacks.picker.grep_word() end,             desc = "Visual selection or word", mode = { "n", "x" } },
            -- search
            { '<leader>s"', function() Snacks.picker.registers() end,                               desc = "Registers" },
            { '<leader>s/', function() Snacks.picker.search_history() end,                          desc = "Search History" },
            -- { "<leader>sa", function() Snacks.picker.autocmds() end,              desc = "Autocmds" },
            -- { "<leader>sb", function() Snacks.picker.lines() end,                 desc = "Buffer Lines" },
            { "<leader>sc", function() Snacks.picker.command_history() end,                         desc = "Command History" },
            -- { "<leader>sd", function() Snacks.picker.diagnostics() end,           desc = "Diagnostics" },
            -- { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end,    desc = "Buffer Diagnostics" },
            { "<leader>sh", function() Snacks.picker.help() end,                                    desc = "Help Pages" },
            -- { "<leader>sH", function() Snacks.picker.highlights() end,            desc = "Highlights" },
            -- { "<leader>si", function() Snacks.picker.icons() end,                 desc = "Icons" },
            { "<leader>sj", function() Snacks.picker.jumps() end,                                   desc = "Jumps" },
            { "<leader>sk", function() Snacks.picker.keymaps() end,                                 desc = "Keymaps" },
            { "<leader>sl", function() Snacks.picker.loclist() end,                                 desc = "Location List" },
            { "<leader>sm", function() Snacks.picker.marks() end,                                   desc = "Marks" },
            { "<leader>sM", function() Snacks.picker.man() end,                                     desc = "Man Pages" },
            -- { "<leader>sp", function() Snacks.picker.lazy() end,                  desc = "Search for Plugin Spec" },
            { "<leader>sq", function() Snacks.picker.qflist() end,                                  desc = "Quickfix List" },
            { "<leader>sr", function() Snacks.picker.resume() end,                                  desc = "Resume" },
            -- { "<leader>su", function() Snacks.picker.undo() end,                  desc = "Undo History" },
            { "<leader>uC", function() Snacks.picker.colorschemes() end,                            desc = "Colorschemes" },
            -- LSP
            -- { "gd",         function() Snacks.picker.lsp_definitions() end,       desc = "Goto Definition" },
            -- { "gD",         function() Snacks.picker.lsp_declarations() end,      desc = "Goto Declaration" },
            -- { "gr",         function() Snacks.picker.lsp_references() end,        nowait = true,                     desc = "References" },
            -- { "gI",         function() Snacks.picker.lsp_implementations() end,   desc = "Goto Implementation" },
            -- { "gy",         function() Snacks.picker.lsp_type_definitions() end,  desc = "Goto T[y]pe Definition" },
            -- { "gai",        function() Snacks.picker.lsp_incoming_calls() end,    desc = "C[a]lls Incoming" },
            -- { "gao",        function() Snacks.picker.lsp_outgoing_calls() end,    desc = "C[a]lls Outgoing" },
            -- Other
            { "<leader>z",  function() Snacks.zen() end,                                            desc = "Toggle Zen Mode" },
            { "<leader>Z",  function() Snacks.zen.zoom() end,                                       desc = "Toggle Zoom" },
            { "<leader>.",  function() Snacks.scratch() end,                                        desc = "Toggle Scratch Buffer" },
            { "<leader>S",  function() Snacks.scratch.select() end,                                 desc = "Select Scratch Buffer" },
            -- { "<leader>n",  function() Snacks.notifier.show_history() end,        desc = "Notification History" },
            -- { "<leader>bd", function() Snacks.bufdelete() end,               desc = "Delete Buffer" },
            { "<leader>cR", function() Snacks.rename.rename_file() end,                             desc = "Rename File" },
            { "<leader>fd", function() require('utils.file_operations').delete_current_file() end,  desc = "Delete File" },
            { "<leader>fn", function() require('utils.file_operations').create_new_file() end,      desc = "New File" },
            -- { "<leader>gB", function() Snacks.gitbrowse() end,                    desc = "Git Browse",               mode = { "n", "v" } },
            -- { "<leader>gg", function() Snacks.lazygit() end,                      desc = "Lazygit" },
            -- { "<leader>un", function() Snacks.notifier.hide() end,           desc = "Dismiss All Notifications" },
            -- { "<c-/>",      function() Snacks.terminal() end,                     desc = "Toggle Terminal" },
            -- { "<c-_>",      function() Snacks.terminal() end,                     desc = "which_key_ignore" },
            -- { "]]",         function() Snacks.words.jump(vim.v.count1) end,  desc = "Next Reference",           mode = { "n", "t" } },
            -- { "[[",         function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference",           mode = { "n", "t" } },
            {
                "<leader>N",
                desc = "Neovim News",
                function()
                    Snacks.win({
                        file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
                        width = 0.6,
                        height = 0.6,
                        wo = {
                            spell = false,
                            wrap = false,
                            signcolumn = "yes",
                            statuscolumn = " ",
                            conceallevel = 3,
                        },
                    })
                end,
            }
        },
        init = function()
            -- herdr 會把 TERM_PROGRAM 設成 herdr，snacks.image 不認得就停用畫圖。
            -- herdr 會把 kitty graphics 轉給外層的 ghostty，所以讓 snacks 當作 ghostty。
            if vim.env.TERM_PROGRAM == "herdr" and vim.env.SNACKS_GHOSTTY == nil then
                vim.env.SNACKS_GHOSTTY = "true"
            end
            vim.api.nvim_create_autocmd("User", {
                pattern = "VeryLazy",
                callback = function()
                    -- Setup some globals for debugging (lazy-loaded)
                    _G.dd = function(...)
                        Snacks.debug.inspect(...)
                    end
                    _G.bt = function()
                        Snacks.debug.backtrace()
                    end

                    -- Override print to use snacks for `:=` command
                    if vim.fn.has("nvim-0.11") == 1 then
                        vim._print = function(_, ...)
                            dd(...)
                        end
                    else
                        vim.print = _G.dd
                    end

                    -- Create some toggle mappings
                    Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
                    Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
                    Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map(
                        "<leader>uL")
                    Snacks.toggle.diagnostics():map("<leader>ud")
                    Snacks.toggle.line_number():map("<leader>ul")
                    Snacks.toggle.option("conceallevel",
                        { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
                        :map("<leader>uc")
                    Snacks.toggle.treesitter():map("<leader>uT")
                    Snacks.toggle.option("background",
                        { off = "light", on = "dark", name = "Dark Background" }):map(
                        "<leader>ub")
                    Snacks.toggle.inlay_hints():map("<leader>uh")
                    Snacks.toggle.indent():map("<leader>ug")
                    Snacks.toggle.dim():map("<leader>uD")
                end,
            })
        end,
    },
    {
        'sindrets/diffview.nvim',
        -- lazy load：只在用到 diffview 指令時才載入。觸發來源是 keymap.lua 的
        -- <leader>d* 全部都是 <cmd>Diffview...<CR>，命中下列 cmd 即會載入。
        cmd = {
            'DiffviewOpen', 'DiffviewClose', 'DiffviewToggleFiles', 'DiffviewFocusFiles',
            'DiffviewRefresh', 'DiffviewFileHistory', 'DiffviewLog',
        },
        config = function()
            local actions = require('diffview.actions')
            require('diffview').setup {
                keymaps = {
                    file_history_panel = {
                        { "n", "<C-d>", actions.open_in_diffview, { desc = "Open commit in Diffview" } },
                    },
                },
            }
        end
    },
    {
        -- 原本掛 DaikyXendo/nvim-material-icon，但 config 其實只 setup 了 devicons，
        -- material-icon 本體沒被用到，故直接收斂成 nvim-web-devicons 一個套件。
        'nvim-tree/nvim-web-devicons',
        config = function()
            require('nvim-web-devicons').setup({
                -- your personnal icons can go here (to override)
                -- you can specify color or cterm_color instead of specifying both of them
                -- DevIcon will be appended to `name`
                override = {
                    zsh = {
                        icon = "",
                        color = "#428850",
                        cterm_color = "65",
                        name = "Zsh"
                    }
                },

                -- globally enable different highlight colors per icon (default to true)
                -- if set to false all icons will have the default icon's color
                color_icons = true,
                -- globally enable default icons (default to false)
                -- will get overriden by `get_icons` option
                default = true,
            })
        end
    },
    {
        "romgrk/barbar.nvim",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            require("barbar").setup {}

            local function apply_current_tab_hl()
                local bg = "#d19a66"
                local fg = "#282c34"
                vim.api.nvim_set_hl(0, "BufferCurrent",      { fg = fg, bg = bg, bold = true })
                vim.api.nvim_set_hl(0, "BufferCurrentIndex", { fg = fg, bg = bg, bold = true })
                vim.api.nvim_set_hl(0, "BufferCurrentMod",   { fg = "#e06c75", bg = bg, bold = true })
                vim.api.nvim_set_hl(0, "BufferCurrentSign",  { fg = fg, bg = bg })
                vim.api.nvim_set_hl(0, "BufferCurrentTarget",{ fg = "#be5046", bg = bg, bold = true })
                vim.api.nvim_set_hl(0, "BufferCurrentIcon",  { bg = bg })
                vim.api.nvim_set_hl(0, "BufferCurrentNumber",{ fg = fg, bg = bg, bold = true })
            end

            apply_current_tab_hl()
            vim.api.nvim_create_autocmd("ColorScheme", {
                pattern = "*",
                callback = apply_current_tab_hl,
            })
        end
    },

    {
        'numToStr/Comment.nvim',
        -- lazy load：只在用註解操作鍵時才載入。Comment 的 gcc/gc/gb 等
        -- mapping 由 setup() 建立，lazy 命中下列 keys 會先載入再 replay 按鍵。
        keys = {
            { 'gcc', mode = 'n',                desc = 'Comment toggle current line' },
            { 'gbc', mode = 'n',                desc = 'Comment toggle current block' },
            { 'gc',  mode = { 'n', 'o', 'x' },  desc = 'Comment toggle linewise' },
            { 'gb',  mode = { 'n', 'o', 'x' },  desc = 'Comment toggle blockwise' },
        },
        config = function()
            require('Comment').setup({
                auto_hide = true,
                -- pre_hook = require('ts_context_commentstring.integrations.comment_nvim').create_pre_hook(),
            })
        end
    },
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup({
                options = {
                    disabled_filetypes = {
                        'NvimTree'
                    },
                },
                sections = {
                    lualine_a = { 'mode' },
                    lualine_b = { 'branch', 'diff', 'diagnostics' },
                    lualine_c = {
                        {
                            'filename',
                            path = 1,
                        }
                    },
                    lualine_x = {
                        get_file_size,
                        'encoding', 'fileformat', 'filetype'
                    },
                    lualine_y = { 'progress' },
                    lualine_z = { 'location', 'tabs' }
                },
                inactive_sections = {
                    lualine_a = {},
                    lualine_b = {},
                    lualine_c = {
                        {
                            'filename',
                            path = 1,
                        }
                    },
                    lualine_x = { 'location' },
                    lualine_y = {},
                    lualine_z = {}
                },
                tabs = {},

                -- winbar = {
                --     lualine_a = {
                --
                --     },
                --     lualine_b = {
                --
                --     },
                --     lualine_c = {
                --     },
                --     lualine_x = {},
                --     lualine_y = {},
                --     lualine_z = {
                --
                --     }
                -- },
                -- inactive_winbar = {
                --     lualine_a = {
                --
                --     },
                --     lualine_b = {},
                --
                --     lualine_c = {
                --
                --     },
                --
                --     lualine_x = {},
                --     lualine_y = {},
                --     lualine_z = {}
                -- }
            })
        end
    },
    -- {
    --     'nvim-tree/nvim-tree.lua',
    --
    --     dependencies = {
    --         'nvim-tree/nvim-web-devicons',
    --         'DaikyXendo/nvim-material-icon',
    --     },
    --     config = function()
    --         require('nvim-tree').setup({
    --             view = {
    --                 float = {
    --                     enable = true, -- 啟用浮動模式
    --                     open_win_config = function()
    --                         local screen_w = vim.opt.columns:get()
    --                         local screen_h = vim.opt.lines:get() - vim.opt.cmdheight:get()
    --                         local window_w = math.floor(screen_w * 0.5)
    --                         local window_h = math.floor(screen_h * 0.5)
    --                         local center_x = (screen_w - window_w) / 2
    --                         local center_y = ((vim.opt.lines:get() - window_h) / 2) -
    --                             vim.opt.cmdheight:get()
    --                         return {
    --                             relative = "editor",
    --                             border = "rounded",
    --                             width = window_w,
    --                             height = window_h,
    --                             row = center_y,
    --                             col = center_x,
    --                         }
    --                     end
    --                 },
    --                 width = 50,
    --             },
    --             renderer = {
    --                 group_empty = true,
    --                 -- ":~:s?$?/..?"
    --                 root_folder_label = ":t"
    --                 -- icons = {
    --                 --     show = { file = true, folder = true, folder_arrow = true, git = true },
    --                 --     glyphs = require('nvim-material-icon').get_icons(),
    --                 -- }
    --             },
    --             filters = {
    --                 dotfiles = false,
    --                 git_ignored = false,
    --             },
    --             live_filter = {
    --                 always_show_folders = false,
    --             },
    --             actions = {
    --                 open_file = {
    --                     quit_on_open = false,
    --                     window_picker = {
    --                         enable = true,
    --                     }
    --                 }
    --             },
    --             hijack_unnamed_buffer_when_opening = false,
    --             hijack_netrw = true,
    --             disable_netrw = true,
    --             update_focused_file = {
    --                 enable = true,
    --                 update_root = false,
    --             },
    --             update_cwd = true,
    --         })
    --         -- vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', {
    --         --     desc = 'Toggle file explorer'
    --         -- })
    --     end
    -- },
    {
        'nvim-telescope/telescope.nvim',
        dependencies = {
            'nvim-lua/plenary.nvim',
            { -- If encountering errors, see telescope-fzf-native README for installation instructions
                'nvim-telescope/telescope-fzf-native.nvim',

                -- `build` is used to run some command when the plugin is installed/updated.
                -- This is only run then, not every time Neovim starts up.
                build = 'make',

                -- `cond` is a condition used to determine whether this plugin should be
                -- installed and loaded.
                cond = function()
                    return vim.fn.executable 'make' == 1
                end,
            },
            { 'nvim-telescope/telescope-ui-select.nvim' },

            -- Useful for getting pretty icons, but requires a Nerd Font.
            { 'nvim-tree/nvim-web-devicons',            enabled = vim.g.have_nerd_font },

        },
        -- 改成 lazy load：只在用到 telescope 時才載入，移出啟動關鍵路徑。
        -- 觸發來源：(1) :Telescope 指令（含 yanky 的 :Telescope yank_history）
        --          (2) 下方 keys 的 <leader>so
        --          (3) lsp.lua 內 gr/gI/<leader>D/ds/ws 等 require('telescope.builtin')，
        --              lazy.nvim 會攔截 require 自動載入
        cmd = 'Telescope',
        keys = {
            {
                '<leader>so',
                function()
                    require('telescope.builtin').oldfiles({ cwd_only = true })
                end,
                desc = '[F]ind [R]ecent files',
            },
        },

        config = function()
            require('telescope').setup({
                defaults = {
                    file_ignore_patterns = {
                        '%.git/',
                        'node_modules/',
                        'dist/'
                    }
                },
                pickers = {
                    find_files = {
                        hidden = true -- include hidden files
                    }
                },
                extensions = {
                    -- ['ui-select'] = {
                    --     require('telescope.themes').get_dropdown() -- picker will be a dropdown instead of fullscreen list
                    -- }
                }
            })

            -- Enable Telescope extensions if they are installed
            -- pcall(require('telescope').load_extension, 'ui-select')
            pcall(require('telescope').load_extension, 'fzf')

            -- See `:help telescope.builtin`
            -- <leader>so（oldfiles）已移到上方 keys 區塊以支援 lazy load
            -- vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
            -- vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })

            -- vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
            -- vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
            -- vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
            -- vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
            -- vim.keymap.set('n', '<leader>sD', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
            -- vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
            -- vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
            -- vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

            -- local Path = require('plenary.path')
            -- local function open_file(filename)
            --     local p = Path:new(filename)
            --     if not p:exists() then
            --         p:touch({ parents = true })
            --     end
            --     vim.cmd('edit ' .. filename)
            -- end
            -- vim.api.nvim_create_user_command('NewFile', open_file, {})
            -- vim.keymap.set('n', '<leader>nf', open_file, { desc = 'Create new file' })

            -- require "multi-grep".setup()
        end
    },
    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        config = true,
        -- use opts = {} for passing setup options
        -- this is equalent to setup({}) function
    },
    {                       -- Useful plugin to show you pending keybinds.
        'folke/which-key.nvim',
        event = 'VimEnter', -- Sets the loading event to 'VimEnter'
        config = function() -- This is the function that runs, AFTER loading
            require('which-key').setup()

            -- Document existing key chains
            require('which-key').add({
                { "<leader>c", group = "[C]ode" },
                { "<leader>d", group = "[D]ocument" },
                { "<leader>r", group = "[R]ename" },
                { "<leader>s", group = "[S]earch" },
                { "<leader>w", group = "[W]orkspace" },
                { "<leader>t", group = "[T]oggle" },
                { "<leader>h", group = "Git [H]unk" },
                -- visual mode
                { "<leader>h", group = "Git [H]unk", mode = "v" },
            })
        end,
    },
    {
        'kylechui/nvim-surround',
        version = "*",
        event = "VeryLazy",
        config = function()
            require('nvim-surround').setup({})
        end
    },
    {
        'ahmedkhalf/project.nvim',
        -- 不再依賴 telescope：<leader>fp 已改用 Snacks.picker.projects，
        -- 原本的 require('telescope').load_extension('projects') 是死碼，
        -- 卻會連帶把 telescope 在啟動時強制載入，故一併移除。
        config = function()
            require('project_nvim').setup({
                silent_chdir = true,
                patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "Makefile" },
            })
        end
    },
    {
        'akinsho/toggleterm.nvim',
        version = "*",
        config = function()
            require("toggleterm").setup {
                size = 20,                -- 水平分割大小
                open_mapping = [[<C-\>]], -- 開關快捷鍵
                shade_terminals = true,
                direction = 'horizontal', -- 預設方向，可改 'float' 或 'vertical'
                autochdir = true
            }

            local HOME     = vim.fn.expand("~")
            local DIR      = HOME .. "/Library/Application Support/lazygit"
            local Terminal = require('toggleterm.terminal').Terminal
            local lazygit  = Terminal:new({
                cmd = "lazygit",
                env = {
                    LG_CONFIG_FILE = DIR ..
                        "/config.yml," .. HOME .. "/.config/lazygit-catppuccin/themes-mergable/frappe/maroon.yml"
                },
                direction = "float",
                display_name = "lazygit",
                hidden = true
            })

            function _lazygit_toggle()
                lazygit:toggle()
            end

            vim.api.nvim_set_keymap("n", "<leader>lg", "<cmd>lua _lazygit_toggle()<CR>",
                { noremap = true, silent = true })
        end
    },
    {
        -- 在 buffer 內排版 markdown（標題、表格、程式碼區塊），不用開瀏覽器。
        'MeanderingProgrammer/render-markdown.nvim',
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
        ft = { 'markdown' },
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {},
    },

    -- ↓↓↓ 以下這段 iamcco/markdown-preview.nvim 已停用（2026-09-01）↓↓↓
    -- 停用理由：upstream 最後一次更新是 2024-07，
    -- 內建的 mermaid.js 鎖死在 10.2 且沒有設定可以換版本，
    -- mermaid 11 之後的新語法（xychart、block-beta、architecture、
    -- flowchart 的 `A@{ shape: ... }`）一律 render 失敗。
    -- 另外它預設 g:mkdp_auto_close = 1，切到別的 buffer 就會把預覽分頁關掉。
    -- 改用再下面那個 live-preview.nvim。
    -- {
    --     "iamcco/markdown-preview.nvim",
    --     cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    --     build = "cd app && npm install",
    --     init = function()
    --         vim.g.mkdp_filetypes = { "markdown" }
    --     end,
    --     ft = { "markdown" },
    -- },
    {
        -- 瀏覽器即時預覽 markdown。後端純 Lua，不需要 node / deno。
        -- 內建 mermaid 11.x，且不會因為切換 buffer 就關掉預覽視窗。
        "brianhuster/live-preview.nvim",
        cmd = { "LivePreview" },
        config = function()
            -- 多個 nvim 實體同時開預覽時的隔離設定。
            -- 背景：這個套件預設 port 固定 5500、且偵測到 port 被佔用時
            -- 只會 notify 警告、不會擋下也不會換 port，兩個實體會同時
            -- 掛在 5500 上，瀏覽器請求打到誰是不可預期的。
            -- 做法：用 cwd 算出一個 5500-5599 之間的 port，
            -- 同一個目錄每次算出來一樣（重開 nvim 可重現），不同目錄幾乎不會撞。
            local cwd = vim.uv.cwd() or ""
            local hash = 0
            for i = 1, #cwd do
                hash = (hash * 31 + cwd:byte(i)) % 100
            end

            require("livepreview.config").set({
                port = 5500 + hash,
                -- server 的根目錄改成「被預覽檔案所在的目錄」，
                -- 預設是 nvim 行程的 cwd，跨實體時會拿 A 的 cwd 去找 B 的檔案。
                -- 副作用：markdown 若引用上層目錄的資源（../assets/x.png）會抓不到。
                dynamic_root = true,
                -- 刻意不指定 picker：套件的設定值清單雖然列了 "snacks.picker"，
                -- 但它的 picker 模組沒有對應實作（實測 picker.snacks == nil），
                -- 指定下去 :LivePreview pick 會直接報 invalid。
                -- 留空會走自動偵測，本設定裝了 telescope，會挑 telescope。
            })
        end,
    },
    -- {
    --     'OXY2DEV/markview.nvim',
    --     lazy = false,
    --     dependencies = {
    --         'nvim-treesitter/nvim-treesitter',
    --         'nvim-tree/nvim-web-devicons'
    --     },
    --     config = function()
    --         require('markview').setup({
    --             modes = { "n", "no", "c" }, -- 只在 normal mode 顯示
    --             hybrid_modes = { "n" },      -- 混合模式
    --
    --             callbacks = {
    --                 on_enable = function(_, win)
    --                     vim.wo[win].conceallevel = 2
    --                     vim.wo[win].concealcursor = "c"
    --                 end
    --             }
    --         })
    --     end
    -- },
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter').install({
                'markdown', 'markdown_inline', 'html', 'lua', 'vim',
                'vimdoc', 'javascript', 'typescript', 'vue', 'python',
            })

            vim.api.nvim_create_autocmd('FileType', {
                pattern = {
                    'markdown', 'html', 'lua', 'vim', 'help',
                    'javascript', 'javascriptreact',
                    'typescript', 'typescriptreact',
                    'vue', 'python',
                },
                callback = function(args)
                    pcall(vim.treesitter.start)
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    -- 對 markdown 額外疊上 regex syntax，補回 TS 沒涵蓋的視覺
                    -- （等同舊版 additional_vim_regex_highlighting = { 'markdown' }）
                    if args.match == 'markdown' then
                        vim.schedule(function()
                            if vim.api.nvim_buf_is_valid(args.buf) then
                                vim.bo[args.buf].syntax = 'markdown'
                            end
                        end)
                    end
                end,
            })
        end
    },
    -- {
    --     "chrisgrieser/nvim-origami",
    --     event = "VeryLazy",
    --     opts = {}, -- needed even when using default config
    --
    --     -- recommended: disable vim's auto-folding
    --     init = function
    --         vim.opt.foldlevel = 99
    --         vim.opt.foldlevelstart = 99
    --     end,
    -- },
    {
        "gbprod/yanky.nvim",
        -- VeryLazy：yank 歷史靠 setup() 註冊的 TextYankPost autocmd 擷取，
        -- VeryLazy 在 UI 畫完後、你實際複製前就會載入，功能不變卻不擋啟動。
        event = "VeryLazy",
        opts = {
            history_length = 10
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
    },
    {
        "3rd/image.nvim",
        build = false, -- so that it doesn't build the rock https://github.com/3rd/image.nvim/issues/91#issuecomment-2453430239
        -- lazy load：markdown 檔（行內圖片渲染）。
        ft = { "markdown" },
        -- 直接開圖檔時，nvim 不會給它 filetype，上面的 ft 不會命中，
        -- image.nvim 的 hijack_file_patterns（把 buffer 換成圖片）就沒機會生效，
        -- 只會看到一堆 binary 亂碼。所以另外用副檔名 pattern 在讀檔前載入。
        event = {
            {
                event = { "BufReadPre", "BufNewFile" },
                pattern = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
            },
        },
        opts = {
            processor = "magick_cli",
            -- 圖片是終端機直接貼在螢幕上的（kitty graphics protocol 經 tmux passthrough），
            -- 不屬於任何 tmux window，所以切到別的 window 時圖片會留在原地不消失。
            -- 開這個選項，image.nvim 才會註冊 FocusLost/FocusGained：
            -- 切走時清圖、切回來重畫。
            tmux_show_only_in_active_window = true,
            -- 上面那個選項的清圖條件是「tmux window id 變了」，
            -- 所以在同一個 window 內切 pane 時不會清圖。
            -- 但切 pane（尤其從 zoom/maximize 跳出來）會觸發 resize，
            -- image.nvim 的 WinResized handler 會把圖重畫一次，
            -- 結果就是圖留在畫面上、看起來跑到隔壁 pane 去了。
            -- 這個選項讓 FocusLost 無條件清圖，連切 pane 也涵蓋。
            -- 代價：離開圖片所在的 pane，圖就消失，切回來才重畫。
            editor_only_render_when_focused = true,
            integrations = {
                -- markdown 內的圖片改由 snacks.image 處理（它也能畫 mermaid）
                markdown = {
                    enabled = false,
                },
                -- html = {
                --    enabled = true
                -- },
                -- css = {
                --     enabled = true
                -- }
            }
        }
    },


    -- Lua
    -- {
    --     "folke/zen-mode.nvim",
    --     opts = {
    --         width = .85
    --         -- your configuration comes here
    --         -- or leave it empty to use the default settings
    --         -- refer to the configuration section below
    --     },
    --     config = function()
    --     end
    -- }

}
