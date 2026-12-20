local CASOS_ESPECIAIS = {
    "dez", "onze", "doze", "treze", "quatorze",
    "quinze", "dezesseis", "dezessete", "dezoito", "dezenove"
}

local UNIDADE = {
    "um", "dois", "tres", "quatro", "cinco",
    "seis", "sete", "oito", "nove"
}

local DEZANA = {
    "vinte", "trinta", "quarenta", "cinquenta", "sessenta",
    "setenta", "oitenta", "noventa"
}

local CENTENA = {
    "cento", "duzentos", "trezentos", "quatrocentos",
    "quinhentos", "seiscentos", "setecentos",
    "oitocentos", "novecentos"
}


local function ate_99(n)
    if n < 10 then return UNIDADE[n] end
    if n < 20 then return CASOS_ESPECIAIS[n - 9] end

    local result = DEZANA[math.floor(n / 10) - 1]

    if n % 10 ~= 0 then
        result = result .. " e " .. UNIDADE[n % 10]
    end

    return result
end


local function ate_999(n)
    if n == 0 then return "" end
    if n == 100 then return "cem" end
    if n < 100 then return ate_99(n) end

    local result = CENTENA[math.floor(n / 100)]

    if n % 100 ~= 0 then
        result = result .. " e " .. ate_99(n % 100)
    end

    return result
end


while true do
    local n = tonumber(io.read())
    if not n then break end

    if n == 0 then
        print("zero")
    else
        local mil = math.floor(n / 1000)
        local rest = n % 1000
        local out = ""

        if mil > 0 then
            if mil == 1 then
                out = "mil"
            else
                out = ate_999(mil) .. " mil"
            end
        end

        if rest > 0 then
            if out ~= "" then
                if rest < 100 or rest % 100 == 0 then
                    out = out .. " e "
                else
                    out = out .. " "
                end
            end

            out = out .. ate_999(rest)
        end

        print(out)
    end
end
