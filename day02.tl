local input = "goobbvvbgrgbgvgbgbgrvvvbborbooorvgobgvvvrrbvrbgoogvrggoggboogvroggvbvvgbgrbgvoovgvvrbogvbbobgovbbgbvbgovgbobbgbvgobgbgggbbbgvggbrrvboggggrrrrbvvrrgbbovgvobogboggggbogvvoovbrvbbgvoovobogovbrbrbovggrgrrvgvvbgrvrvrgrrvbrogvbrggoovobrgbvbbgbbvogbbrvvbgbbbgvggbogvobgovgorogovvgorvgbrogbrbbvoobgrovboogovbbgoggrogovgbgrbgvbgrbgovbbvvovbborboogbrvorgoogvogbbvogbvvbbbbggggbbobgvrvoorbrgvgbgbbvogrbogbovrvobvvvvbbgbvbbvogobgrobvvbgbbrbbvvbggogbbbbrrrbbvgrgbgvrbrbrorvogggogvbboggrbrovbgrbrroobooogbvgvggbovgogbggrvovrggrgogbgbovbbgbogvgbrbbvvorgboobgbvorrbvvgbobbggbgovgboogorbobogorbobovgobgbovvbobbbbvvoovvgoogbbroggvgbobbogggvgvggogrgboobvgggborvbbgvgbgoobbgborvbgvogvoobovovogbvovvoobbvvbbvvobgooobvgggovgogggvvgbbvgrrobrboovrbggobooovrogbbrvbbrbvrovgvvrggogrbbbbrbrobvovovvrovvgrgggvrogovbgggovboobgvbgvbvrvovrbgbobbvrgbvggvrvggvgvbbogoroogbvvbbgbborvgrgbbroboobobobbggvvobrggbvvorggbrbgrrgbbbrrbbgrbbvvgrvvrbbgrbrgbrbrbrbvgro"
local current = "r"

local indexes: {string: number} = {
    r = 1,
    o = 2,
    y = 3,
    g = 4,
    b = 5,
    v = 6,
}

local function get_distance(step: string): number
    if indexes[current] < indexes[step] then
        return indexes[step] - indexes[current]
    end

    return 6 - (indexes[current] - indexes[step])
end

local function solve(instructions: string): number
    local res: number = 0

    for i = 1, #instructions do
        local step = string.sub(instructions, i, i)
        res = res + get_distance(step)
        current = step
    end
    return res
end

local sorted: {string} = {}

for i = 1, #input do
    local step = string.sub(input, i, i)
    table.insert(sorted, step)
end

local function compare(a: string, b: string): boolean
    return get_distance(a) > get_distance(b)
end

table.sort(sorted, compare)

local rearranged = ""

for _, i in ipairs(sorted) do
    rearranged = rearranged .. i
end

print("p1: " .. solve(input))
current = "r"
print("p2: " .. solve(rearranged))
