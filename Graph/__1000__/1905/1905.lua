local DELTAS = {{-1, 0}, {0, 1}, {1, 0}, {0, -1}}

local function ReadLine()
    local line
    repeat
        line = io.read("*l")
    until line == nil or line:match("%S")
    return line
end

local function Backtrack(visiteds, maze, i, j)
    if i == 5 and j == 5 then return true end
    visiteds[i][j] = true
    for _, delta in ipairs(DELTAS) do
        local ni = i + delta[1]
        local nj = j + delta[2]
        if ni >= 1 and ni <= #maze and nj >= 1 and nj <= #maze[1] then
            if visiteds[ni][nj] == false and maze[ni][nj] == 0 then
                if Backtrack(visiteds, maze, ni, nj) then
                    return true
                end
            end
        end
    end
    return false
end

local n = tonumber(ReadLine())
for i=1, n do

    local maze = {}
    local visiteds = {}
    for x=1, 5 do
        local line = ReadLine():gmatch("%d")
        maze[x] = {}
        visiteds[x] = {}
        for y=1, 5 do
            maze[x][y] = tonumber(line())
            visiteds[x][y] = false
        end
    end

    local ans = false
    if maze[1][1] == 0 and maze[5][5] == 0 then
       ans = Backtrack(visiteds, maze, 1, 1)
    end
    if ans then
       print("COPS")
    else
       print("ROBBERS")
    end

end
