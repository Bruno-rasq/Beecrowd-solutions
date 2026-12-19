from collections import deque

burrows, tunnels, snakes = [int(x) for x in input().split()]

visiteds = [False] * (burrows + 1)
buttows_map = {}

for i in range(1, burrows + 1):
    buttows_map[i] = {}


# Leitura dos túneis
for i in range(tunnels):
    a, b = [int(x) for x in input().split()]

    buttows_map[a][b] = True
    buttows_map[b][a] = True


# Percorrer as tocas alcançáveis pelas cobras
for snake_burrow in [int(x) for x in input().split()]:

    if visiteds[snake_burrow]:
        continue

    queue = deque([snake_burrow])
    visiteds[snake_burrow] = True

    while len(queue) > 0:
        curr = queue.popleft()

        for next in buttows_map[curr]:
            if not visiteds[next]:
                visiteds[next] = True
                queue.append(next)


F, B, Q = [int(x) for x in input().split()]

print("PEGO" if visiteds[F] else "SEGURO")
print("PEGO" if visiteds[B] else "SEGURO")
print("PEGO" if visiteds[Q] else "SEGURO")