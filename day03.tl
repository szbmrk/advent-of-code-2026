local map: {{string}} = {}

for line in io.lines("inputs/day03.txt") do
    local row: {string} = {}
    for i = 1, #line do
        table.insert(row, string.sub(line, i, i))
    end
    table.insert(map, row)
end

local x_limit = #map[1]
local y_limit = #map

local function min(a: integer, b: integer): integer
    return a < b and a or b
end

local function max(a: integer, b: integer): integer
    return a > b and a or b
end

local function squares(x: integer, y: integer): integer
    local res: integer = 0
    if map[y][x] == "#" then
        for step = 1, min(x_limit - x, y_limit - y) do
            local corners: {{integer, integer}} = {
                {y, x + step}, {y + step, x}, {y + step, x + step}
            }

            local is_square = true
            for _, corner in ipairs(corners) do
                if map[corner[1]][corner[2]] ~= "#" then
                    is_square = false
                end
            end

            if is_square then
                res = res + 1
            end
        end
    end

    return res
end

local function squares_with_rotation(x: integer, y: integer): integer
    local res: integer = 0
    if map[y][x] == "#" then
        for step = 1, max(x_limit - x, y_limit - y) do
            for r = 0, max(x_limit - x, y_limit - y) do
                local corners: {{integer, integer}} = {
                    {y + r, x + step},
                    {y + step, x - r},
                    {y + step + r, x + step - r},
                }

                local is_square = true

                for _, corner in ipairs(corners) do
                    if corner[1] <= y_limit and corner[2] <= x_limit then
                        if map[corner[1]][corner[2]] ~= "#" then
                            is_square = false
                        end
                    else
                        is_square = false
                    end
                end

                if is_square then
                    res = res + 1
                end
            end
        end
    end

    return res
end

local p1: number = 0
local p2: number = 0

for i = 1, #map - 1 do
    for j = 1, #map[i] - 1 do
        p1 = p1 + squares(j, i)
        p2 = p2 + squares_with_rotation(j, i)
    end
end

print("p1: " .. p1)
print("p2: " .. p2)
