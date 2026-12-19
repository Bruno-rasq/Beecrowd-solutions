local nburrows, mtunnels, ksnakes = io.read("*n", "*n", "*n")

local burrows = {}         -- tocas e suas conexões 
local snakesRange = {}     -- tocas que as cobras alcançam 

for i=1, nburrows do
    burrows[i] = {}
    snakesRange[i] = false
end

for i=1, mtunnels do
    local tunnelA, tunnelB = io.read("*n", "*n")
    table.insert(burrows[tunnelA], tunnelB)
    table.insert(burrows[tunnelB], tunnelA)
end

-- dfs: percorrer todos as tocas que uma cobra é capaz de alcançar 
local function dfs(start)

    local stack = {start}

    while #stack > 0 do
        local current = table.remove(stack)

        if not snakesRange[current] then
            snakesRange[current] = true

            for _, next in ipairs(burrows[current]) do
                if not snakesRange[next] then
                    table.insert(stack, next)
                end
            end
        end
    end

end

-- para cada cobra, marca as tocas que ele consegue alcançar.
io.read("*l")

for snake_burrow in io.read("*l"):gmatch("%d+") do
    dfs(tonumber(snake_burrow))
end

local F, B, Q = io.read("*n", "*n", "*n")

print(snakesRange[F] and "PEGO" or "SEGURO")
print(snakesRange[B] and "PEGO" or "SEGURO")
print(snakesRange[Q] and "PEGO" or "SEGURO")