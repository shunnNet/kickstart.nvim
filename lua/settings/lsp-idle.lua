-- 失焦超過 vim.g.lsp_idle_ms（預設 15 分鐘） 就停掉所有 LSP 釋放記憶體；回到焦點時重新啟動
local DEFAULT_IDLE_MS = 15 * 60 * 1000

local timer = vim.uv.new_timer()
local group = vim.api.nvim_create_augroup('lsp-idle', { clear = true })

vim.api.nvim_create_autocmd('FocusLost', {
    group = group,
    callback = function()
        timer:stop()
        timer:start(vim.g.lsp_idle_ms or DEFAULT_IDLE_MS, 0, vim.schedule_wrap(function()
            for _, client in ipairs(vim.lsp.get_clients()) do
                client:stop()
            end
        end))
    end,
})

vim.api.nvim_create_autocmd('FocusGained', {
    group = group,
    callback = function()
        timer:stop()
        if #vim.lsp.get_clients() == 0 then
            -- 與 vim.lsp.enable() 內部相同的方式，讓已開啟的 buffer 重新 attach
            vim.cmd.doautoall('nvim.lsp.enable FileType')
        end
    end,
})
