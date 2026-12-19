#include <iostream>
#include <unordered_map>
#include <sstream>
using namespace std;

int main() {
    int n;
    cin >> n;
    
    while(n--){
        
        int dictSize, lyricLines;
        cin >> dictSize >> lyricLines;

        cin.ignore();

        unordered_map<string, string> dict;
        
        for(size_t i = 0; i < dictSize; i++){
            string original, translate;
            getline(cin, original);
            getline(cin, translate);

            dict[original] = translate;
        }

        for(size_t i = 0; i < lyricLines; i++){
            
            string line;
            getline(cin, line);

            stringstream iss(line);
            stringstream out;

            string token;
            bool first = true;

            while(iss >> token){
                if(!first) out << " ";
                first = false;

                if(dict.find(token) == dict.end()){
                    out << token;
                    continue;
                }

                out << dict[token];
            }

            cout << out.str() << "\n";
        }

        cout << "\n";
    }
    return 0;
}
