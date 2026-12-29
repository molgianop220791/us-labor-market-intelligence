// National BLS totals incl. 2025, used only to test the projection
let
    US     = Table.SelectRows(stg_BLS, each [area_fips] = "US000"),
    Named  = Table.Join(US, "IndustryCode", Table.SelectColumns(DimIndustry, {"IndustryCode", "Industry"}), "IndustryCode", JoinKind.Inner),
    Final  = Table.Sort(Table.SelectColumns(Named, {"Year", "Industry", "Employees", "TotalWages"}), {{"Year", Order.Ascending}, {"Industry", Order.Ascending}})
in
    Final
