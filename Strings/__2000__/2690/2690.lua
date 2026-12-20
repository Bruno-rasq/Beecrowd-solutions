-- Mapeamento das teclas para os digitos do codigo.
local Keys = {
    ["G"] = "0", ["Q"] = "0", ["a"] = "0", ["k"] = "0", ["u"] = "0",
    ["I"] = "1", ["S"] = "1", ["b"] = "1", ["l"] = "1", ["v"] = "1",
    ["E"] = "2", ["O"] = "2", ["Y"] = "2", ["c"] = "2", ["m"] = "2", ["w"] = "2",
    ["F"] = "3", ["P"] = "3", ["Z"] = "3", ["d"] = "3", ["n"] = "3", ["x"] = "3",
    ["J"] = "4", ["T"] = "4", ["e"] = "4", ["o"] = "4", ["y"] = "4",
    ["D"] = "5", ["N"] = "5", ["X"] = "5", ["f"] = "5", ["p"] = "5", ["z"] = "5",
    ["A"] = "6", ["K"] = "6", ["U"] = "6", ["g"] = "6", ["q"] = "6",
    ["C"] = "7", ["M"] = "7", ["W"] = "7", ["h"] = "7", ["r"] = "7",
    ["B"] = "8", ["L"] = "8", ["V"] = "8", ["i"] = "8", ["s"] = "8",
    ["H"] = "9", ["R"] = "9", ["j"] = "9", ["t"] = "9",
}

local n = io.read("*n")
io.read("*l")

for i=1, n do

    local input = io.read("*l")
    local code = ""
    local char_idx = 1

    while #code < 12 and char_idx <= #input do
        local char = input:sub(char_idx, char_idx)

        if char ~= " " and char ~= "\t" then
            if Keys[char] then
                code = code .. Keys[char]
            end
        end

        char_idx = char_idx + 1
    end

    print(code)
end
