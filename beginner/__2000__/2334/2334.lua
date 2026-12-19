local DIGITS = {"0","1","2","3","4","5","6","7","8","9"}
local buffer = {}

while true do
    local n = io.read("*l")

    if n == "-1" then break end

    if n == "0" then
        buffer[#buffer + 1] = "0\n"
    else

        local num = tonumber(n)

        if num and math.type(num) == "integer" then
            buffer[#buffer + 1] = tostring(num - 1) .. "\n"

        else
            local str_n = {}

            for i = 1, #n do
                str_n[i] = tonumber(n:sub(i, i))
            end

            for i = #str_n, 1, -1 do
                str_n[i] = (str_n[i] - 1) % 10

                if str_n[i] ~= 9 then
                    break
                end
            end

            for i = 1, #str_n do
                str_n[i] = DIGITS[str_n[i] + 1]
            end

            local result = table.concat(str_n):gsub("^0+", "")
            buffer[#buffer + 1] = result .. "\n"
        end
    end
end

io.write(table.concat(buffer))
    
