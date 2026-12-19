#include <iostream>
using namespace std;

int main() {
    string input;
    getline(cin, input);

    int parentheses = 0;
    int brackets = 0;
    int braces = 0;
    int ans = 0;

    for(const char& chr : input){
        if(chr == '(') parentheses++;
        if(chr == ')') {
            if(parentheses > 0)
                parentheses--;
            else
                ans++;
        }
        
        if(chr == '[') brackets++;
        if(chr == ']') {
            if(brackets > 0)
                brackets--;
            else
                ans++;
        }
        
        if(chr == '{') braces++;
        if(chr == '}') {
            if(braces > 0)
                braces--;
            else
                ans++;
        }
    }

    ans += (parentheses + brackets + braces);

    cout << ans << "\n";
    return 0;
}