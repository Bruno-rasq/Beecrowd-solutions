#include <iostream>
#include <vector>
#include <stack>
#include <sstream>
using namespace std;


int main() {

    int height, width, amountInserts;

    while(cin >> height >> width >> amountInserts){

        if(height == 0 && width == 0 && amountInserts == 0) break;

        vector<stack<int>> stacks(width);

        for(size_t i = 0; i < height; i++){
            for(size_t j = 0; j < width; j++){
                int value;
                cin >> value;
                if(value != 0) stacks[j].push(value);
            }
        }

        int pos = width - 1;

        for(size_t i = 0; i < amountInserts; i++){
            int value;
            cin >> value;

            while(pos >= 0 && stacks[pos].size() >= height){
                pos--;
            }

            if(pos >= 0){
                stacks[pos].push(value);
            }
        }

        // PREENCHER AS PILHAS COM ZEROS
        for(size_t j = 0; j < width; j++){
            while(stacks[j].size() < height){
                stacks[j].push(0);
            }
        }

        // RECONSTRUIR E EXIBIR A MATRIX
        for(size_t i = 0; i < height; i++){
            stringstream buffer;

            for(size_t j = 0; j < width; j++){
                int value = stacks[j].top();
                stacks[j].pop();

                if(j > 0) buffer << " ";
                buffer << value;
            }

            cout << buffer.str() << "\n";
        }
    }
}
