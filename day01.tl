local map: {number: number} = {}

for line in io.lines("inputs/day01.txt") do
    local id = tonumber(line)
    map[id] = map[id] == nil and 1 or map[id] + 1
end

local function ids_of_map(): {number}
    local ids: {number} = {}
    for x in pairs(map) do
        table.insert(ids, x)
    end
    return ids
end

local function solve(compare: function(a: number, b: number): boolean): number
    local ids = ids_of_map()
    table.sort(ids, compare)

    local res: number = 1

    for i = 1, 3 do
        res = res * ids[i]
    end

    return res
end

local function asc(a: number, b: number): boolean
    return map[a] > map[b]
end

local function desc(a: number, b: number): boolean
    return map[a] < map[b]
end

print("p1: " .. solve(asc))
print("p2: " .. solve(desc))
