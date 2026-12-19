#include <bits/stdc++.h>
using namespace std;

#define MATRIX array<array<int, 5>, 5>

const vector<pair<int, int>> DELTAS = {{-1, 0}, {0, 1}, {1, 0}, {0, -1}};

bool BACKTRACK(MATRIX& visiteds, MATRIX& board, int x, int y){
    if(x == 4 && y == 4) return true;
    visiteds[x][y] = 1;
    for(const auto& [dx, dy] : DELTAS){
        int nx = x + dx;
        int ny = y + dy;
        if(0 <= nx && nx < 5 && 0 <= ny && ny < 5)
            if(visiteds[nx][ny] == 0 && board[nx][ny] == 0)
                if(BACKTRACK(visiteds, board, nx, ny))
                    return true;
    }
    return false;
}

int main() {

    int T;
    cin >> T;

    for(size_t i = 0; i < T; i++){
        MATRIX maze;
        MATRIX visiteds;

        for(size_t x = 0; x < 5; x++){
            for(size_t y = 0; y < 5; y++){
                cin >> maze[x][y];
                visiteds[x][y] = 0;
            }
        }
        bool ans = false;
        if(maze[0][0] == 0 && maze[4][4] == 0)
            ans = BACKTRACK(visiteds, maze, 0, 0);
        
        cout << (ans ? "COPS" : "ROBBERS") << "\n";
    }
    return 0;
}
