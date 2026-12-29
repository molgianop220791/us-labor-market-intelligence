// Control: cells BLS withholds for confidentiality
let
    Hidden = Table.SelectRows(stg_BLS_State, each [IsSuppressed]),
    Named  = Table.Join(Hidden, "IndustryCode", Table.SelectColumns(DimIndustry, {"IndustryCode", "Industry"}), "IndustryCode", JoinKind.Inner)
in
    Table.Sort(Table.SelectColumns(Named, {"Year", "State", "Industry", "Establishments"}), {{"Year", Order.Ascending}, {"State", Order.Ascending}})
