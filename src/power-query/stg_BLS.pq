// Silver: BLS private-sector rows, suppression flagged
let
    Source   = src_BLS,
    Typed    = Table.TransformColumnTypes(Source, {{"own_code", Int64.Type}, {"industry_code", Int64.Type}, {"year", Int64.Type}, {"annual_avg_estabs", Int64.Type}, {"annual_avg_emplvl", Int64.Type}, {"total_annual_wages", Int64.Type}, {"avg_annual_pay", Int64.Type}}, "en-US"),
    Private  = Table.SelectRows(Typed, each [own_code] = 5),
    Renamed  = Table.RenameColumns(Private, {{"industry_code", "IndustryCode"}, {"year", "Year"}, {"annual_avg_estabs", "Establishments"}, {"annual_avg_emplvl", "Employees"}, {"total_annual_wages", "TotalWages"}, {"avg_annual_pay", "AvgWage"}}),
    Flag     = Table.AddColumn(Renamed, "IsSuppressed", each Text.Trim([disclosure_code] ?? "") = "N", type logical),
    Kept     = Table.SelectColumns(Flag, {"area_fips", "Year", "IndustryCode", "Establishments", "Employees", "TotalWages", "AvgWage", "IsSuppressed"})
in
    Kept
