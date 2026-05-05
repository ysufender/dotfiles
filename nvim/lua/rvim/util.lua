local util = {}

---@generic T, U
---@alias Key T
---@alias Value U
---@param case `T`
---@return fun(T):fun():Value?
function util.switch(case)
    ---@param cases table<Key, fun():Value>
    ---@return Value?
    return function(cases)
        local match = cases[case]
        if match then return case() end
        local default = case["default"]
        if default then return default() end
        return nil
    end
end

return util
