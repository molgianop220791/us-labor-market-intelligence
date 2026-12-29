// Fact: one row per year, state and industry
let
    // 2017-2020 comes from the lab file; BLS adds total wages and the years after 2020
    BLS      = Table.Buffer(Table.SelectRows(stg_BLS_State, each not [IsSuppressed])),
    Wages    = Table.RenameColumns(Table.SelectColumns(BLS, {"Year", "StateFIPS", "IndustryCode", "TotalWages"}), {{"Year", "Y2"}, {"StateFIPS", "S2"}, {"IndustryCode", "I2"}}),
    Lab      = Table.RenameColumns(stg_Lab, {{"Avg Annual Wage", "AvgWage"}}),
    LabJoin  = Table.Join(Lab, {"Year", "StateFIPS", "IndustryCode"}, Wages, {"Y2", "S2", "I2"}, JoinKind.LeftOuter),
    LabTag   = Table.AddColumn(LabJoin, "Source", each "Lab file", type text),
    LabMax   = List.Max(stg_Lab[Year]),
    BLSNew   = Table.SelectRows(BLS, each [Year] > LabMax),
    BLSTag   = Table.AddColumn(BLSNew, "Source", each "BLS QCEW", type text),
    Cols     = {"Year", "StateFIPS", "IndustryCode", "State", "Industry", "Establishments", "Employees", "AvgWage", "TotalWages", "Source"},
    BLSAll   = Table.Combine({Table.RemoveColumns(BLSTag, {"area_fips", "IsSuppressed"}), stg_BLS_Residual}),
    BLSNamed = Table.Join(BLSAll, "IndustryCode", Table.SelectColumns(DimIndustry, {"IndustryCode", "Industry"}), "IndustryCode", JoinKind.Inner),
    Appended = Table.Combine({Table.SelectColumns(LabTag, Cols), Table.SelectColumns(BLSNamed, Cols)}),
    Typed    = Table.TransformColumnTypes(Appended, {{"Year", Int64.Type}, {"StateFIPS", Int64.Type}, {"IndustryCode", Int64.Type}, {"State", type text}, {"Industry", type text}, {"Establishments", Int64.Type}, {"Employees", Int64.Type}, {"AvgWage", Int64.Type}, {"TotalWages", type number}, {"Source", type text}}),
    Sorted   = Table.Sort(Typed, {{"Year", Order.Ascending}, {"IndustryCode", Order.Ascending}, {"StateFIPS", Order.Ascending}})
in
    Sorted
