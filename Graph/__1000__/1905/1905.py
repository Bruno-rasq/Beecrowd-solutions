from collections import deque
import sys

DELTAS = [(-1, 0), (0, 1), (1, 0), (0, -1)]

def BACKTRACK(maze, i, j, visiteds):
    if i == 4 and j == 4: return True

    visiteds[i][j] = True

    for dx, dy in DELTAS:
        nx, ny = i + dx, j + dy
        if 0 <= nx < 5 and 0 <= ny < 5:
            if maze[nx][ny] == 0 and not visiteds[nx][ny]:
                if BACKTRACK(maze, nx, ny, visiteds):
                    return True

    return False

DATA = list(map(int, sys.stdin.read().split()))

T = DATA[0]
POS = 1

for _ in range(T):

    maze = []

    for i in range(5):
        maze.append(DATA[POS:POS + 5])
        POS += 5

    visiteds = [[False] * 5 for _ in range(5)]
    ans = False
    if maze[0][0] == 0 and maze[4][4] == 0:
        ans = BACKTRACK(maze, 0, 0, visiteds)

    print("COPS" if ans else "ROBBERS")
    