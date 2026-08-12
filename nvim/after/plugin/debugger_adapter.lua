local dap = require("dap")
local ui = require("dapui")
local virtual_text = require("nvim-dap-virtual-text")

---@return { program: string, args: string, command: string }
local function readDebugConfig()
    local cwd = vim.fn.getcwd()

    local config = {}
    local f, _ = loadfile(cwd.."/debug.cfg", "bt", config)

    if f then
        f()

        return config
    else
        -- local prog = vim.fn.input('Path to executable: ', cwd .. '/', 'file')
        return {
            program = dap.ABORT,
            args = {},
            command = nil,
        }
    end
end

dap.set_log_level("TRACE")

local gdbconf = {
    {
        type = "gdb",
        request = "launch",
        name = "Launch GDB",
        program = function()
            local prog = readDebugConfig().program
            return prog
        end,
    }
}

dap.adapters.gdb = function(callback)
    local config = readDebugConfig()

    if config.command then
        vim.cmd("!"..config.command)
    end

    callback {
        type = "executable",
        command = "gdb",
        args = {
            "--interpreter=dap",
            "--quiet",
            "--eval-command", "file "..config.program,
            "--eval-command", "set args "..config.args,
        }
    }
end

dap.configurations = {
    c = gdbconf,
    cpp = gdbconf,
    zig = gdbconf,
}

vim.fn.sign_define("DapBreakpoint", {text="B", texthl="", linehl="", numhl=""})
vim.fn.sign_define("DapBreakpointCondition", {text="?B", texthl="", linehl="", numhl=""})
vim.fn.sign_define("DapStopped", {text="->", texthl="", linehl="", numhl=""})
vim.fn.sign_define("DapBreakpointRejected", {text="X", texthl="", linehl="", numhl=""})

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint)
vim.keymap.set("n", "<leader>drc", dap.run_to_cursor)
vim.keymap.set("n", "<leader>dc", dap.continue)
vim.keymap.set("n", "<leader>dsi", dap.step_into)
vim.keymap.set("n", "<leader>dso", dap.step_over)
vim.keymap.set("n", "<leader>dsu", dap.step_out)
vim.keymap.set("n", "<leader>dr", dap.restart)
vim.keymap.set("n", "<leader>dq", dap.terminate)
vim.keymap.set("n", "<space>d?", function()
    ui.eval(nil, { enter = true })
end)

dap.listeners.before.attach.dapui_config = function() ui.open() end
dap.listeners.before.launch.dapui_config = function() ui.open() end
dap.listeners.before.event_terminated.dapui_config = function() ui.close() end
dap.listeners.before.event_exited.dapui_config = function() ui.close() end

ui.setup()
virtual_text.setup()
