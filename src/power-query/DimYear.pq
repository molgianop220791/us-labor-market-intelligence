// Dimension: year with CPI, deflator and exchange rate
let
    Cpi    = fnAnnualAverage("fred_CPIAUCNS.csv", "CPI"),
    Fx     = Table.RenameColumns(fnAnnualAverage("fred_EXUSAL.csv", "USDperAUD"), {{"Year", "FxYear"}}),
    Joined = Table.RemoveColumns(Table.Join(Cpi, "Year", Fx, "FxYear", JoinKind.Inner), {"FxYear"}),
    Kept   = Table.SelectRows(Joined, each [Year] >= 2017 and [Year] <= param_LastYear),
    Base   = Table.SelectRows(Kept, each [Year] = param_LastYear)[CPI]{0},
    Defl   = Table.AddColumn(Kept, "Deflator", each Base / [CPI], type number),
    Aud    = Table.AddColumn(Defl, "AUDperUSD", each 1 / [USDperAUD], type number),
    Phase  = Table.AddColumn(Aud, "Phase", each if [Year] < 2020 then "Before" else if [Year] = 2020 then "Shock" else if [Year] <= 2022 then "Rebound" else "After", type text)
in
    Table.Sort(Phase, {{"Year", Order.Ascending}})
