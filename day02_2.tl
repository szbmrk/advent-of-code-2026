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

local counts: {string: number} = {}
local order = {"r", "v", "b", "g", "y", "o"}

local function get_distance(step: string): number
    if indexes[current] < indexes[step] then
        return indexes[step] - indexes[current]
    end

    return 6 - (indexes[current] - indexes[step])
end

local function p1(): number
    local res: number = 0

    for i = 1, #input do
        local step = string.sub(input, i, i)
        counts[step] = counts[step] == nil and 1 or counts[step] + 1
        res = res + get_distance(step)
        current = step
    end
    return res
end

local function p2(): number
    local res: number = 0

    for _, step in ipairs(order) do
        if counts[step] ~= nil then
            res = res + get_distance(step)
            current = step
            res = res + get_distance(step) * (counts[step] - 1)
        end
    end
    return res
end

print("p1: " .. p1())
current = "r"
print("p2: " .. p2())
