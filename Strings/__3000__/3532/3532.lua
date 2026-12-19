local n = tonumber(io.read())

for i=1, n do
    local word = io.read()

    if word:sub(-1):match("[aeiou]") then
        word = word .. "h"
    end

    io.write(word .. "\n")
end