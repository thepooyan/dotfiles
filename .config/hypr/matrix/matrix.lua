local matrix_size = 3
local matrix_max = matrix_size - 1

local function clamp(n)
    return math.max(0, math.min(n, matrix_max))
end

local function cycle(n)
    return (n + matrix_size) % matrix_size
end

local active = hl.get_active_workspace()
local active_ws = tonumber(active.name)

local row = math.floor((active_ws - 1) / matrix_size)
local col = (active_ws - 1) % matrix_size

local direction = arg[1] or "right"

if direction == "up" then
    row = cycle(row - 1)
elseif direction == "down" then
    row = cycle(row + 1)
elseif direction == "left" then
    col = cycle(col - 1)
else
    col = cycle(col + 1)
end

local ws = row * matrix_size + col + 1

hl.dispatch(hl.dsp.focus({ workspace = tostring(ws) }))
