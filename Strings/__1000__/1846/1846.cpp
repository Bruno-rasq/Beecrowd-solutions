#include <bits/stdc++.h>
using namespace std;

const vector<string> unidade = {
    "", "um", "dois", "tres", "quatro", "cinco",
    "seis", "sete", "oito", "nove"
};

const vector<string> casos_especiais = {
    "dez", "onze", "doze", "treze", "quatorze",
    "quinze", "dezesseis", "dezessete", "dezoito", "dezenove"
};

const vector<string> dezena = {
    "", "", "vinte", "trinta", "quarenta", "cinquenta",
    "sessenta", "setenta", "oitenta", "noventa"
};

const vector<string> centena = {
    "", "cento", "duzentos", "trezentos", "quatrocentos", "quinhentos",
    "seiscentos", "setecentos", "oitocentos", "novecentos"
};

string ate_99(int n) {
    if (n < 10) return unidade[n];
    if (n < 20) return casos_especiais[n - 10];
    
    string resultado = dezena[n / 10];
    if (n % 10 != 0) 
        resultado += " e " + unidade[n % 10];
    
    return resultado;
}

string ate_999(int n) {
    
    if (n == 0) return "";
    if (n == 100) return "cem";
    if (n < 100) return ate_99(n);

    string res = centena[n / 100];
    int resto = n % 100;
    
    if (resto != 0)
        res += " e " + ate_99(resto);
    
    return res;
}

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int n;
    while (cin >> n) {
        if (n == 0) {
            cout << "zero\n";
            continue;
        }
        int mil = n / 1000;
        int resto = n % 1000;
        string out;

        if (mil > 0) {
            if (mil == 1) out = "mil";
            else out = ate_999(mil) + " mil";
        }
        if (resto > 0) {
            if (!out.empty()) {
                if (resto < 100 || resto % 100 == 0) out += " e ";
                else out += " ";
            }
            out += ate_999(resto);
        }
        cout << out << "\n";
    }
    return 0;
}