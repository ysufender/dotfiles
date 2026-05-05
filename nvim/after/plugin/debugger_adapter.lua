local dap = require("dap")
local ui = require("dapui")

dap.set_log_level("TRACE")

---@return { program: string, args: string[], command: string }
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

local gdb_server_port = 2159
local gdbPid = 0
local function attach()
    if gdbPid ~= 0 then
        local choice = vim.fn.input("A gdbserver is already running on port "..tostring(gdb_server_port).." with pid "..tostring(gdbPid).."Kill? [Y/N]")
        if choice == "Y" or choice == "y" then
            vim.uv.kill(gdbPid)
        else
            return
        end
    end

    local config = readDebugConfig()
    if config.command ~= nil then
        vim.cmd("!"..config.command)
    end

    local stdout, stderr = vim.uv.new_pipe(false), vim.uv.new_pipe(false)

    vim.uv.read_start(stdout, function(err, data)
        if err then
        elseif data then
            dap.repl.append("[gdbserver stdout] " .. data, "$", { newline = false })
        else
        end
    end)

    vim.uv.read_start(stderr, function(err, data)
        if err then
        elseif data then
            dap.repl.append("[gdbserver stderr] " .. data, "$", { newline = false })
        else
        end
    end)

    local _, pid, err = vim.uv.spawn("gdbserver", {
            args = {
                "localhost:"..tostring(gdb_server_port),
                config.program,
                "--once",
            },
            stdio = { nil, stdout, stderr },
        },
        function (_, _)
            gdbPid = 0
            stderr:shutdown()
            stdout:shutdown()
        end
    )

    if err then
        print(err)
    else
        vim.schedule(function()
            ui.open()
        end)
        gdbPid = pid
    end
end

local gdbconf = {
    {
        type = "gdb",
        request = "launch",
        name = "Attach to GDB server",
        program = function()
            local prog = readDebugConfig().program
            return prog
        end,
    }
}

dap.adapters = {
    gdb = function(callback, _)
        local config = readDebugConfig()

        callback {
            type = "executable",
            command = "gdb",
            args = {
                "--interpreter=dap",
                "--quiet",
                "--eval-command", "file "..config.program,
                "--eval-command", "target remote localhost:"..tostring(gdb_server_port),
                "--args", config.args,
            }
        }
    end,
}

dap.configurations = {
    c = gdbconf,
    cpp = gdbconf,
    zig = gdbconf,
}

vim.fn.sign_define("DapBreakpoint", {text="B", texthl="", linehl="", numhl=""})
vim.fn.sign_define("DapBreakpointCondition", {text="?B", texthl="", linehl="", numhl=""})
vim.fn.sign_define("DapStopped", {text="->", texthl="", linehl="", numhl=""})
vim.fn.sign_define("DapBreakpointRejected", {text="X", texthl="", linehl="", numhl=""})

vim.keymap.set("n", "<leader>db", function() dap.toggle_breakpoint() end)
vim.keymap.set("n", "<leader>dc", function() dap.continue() end)
vim.keymap.set("n", "<leader>di", function() dap.step_into() end)
vim.keymap.set("n", "<leader>dov", function() dap.step_over() end)
vim.keymap.set("n", "<leader>dbg", function() attach() end)
vim.keymap.set("n", "<leader>do", function() dap.step_out() end)
vim.keymap.set("n", "<leader>dr", function() dap.repl.open() end)
vim.keymap.set("n", "<leader>dq", function() dap.terminate() ui.close() end)

ui.setup({
    layout = {
        elements = {
            {
                id = "console",
                size = 0
            }
        },
    }
})
