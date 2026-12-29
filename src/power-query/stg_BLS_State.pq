// Silver: BLS rows for the 48 states
let
    States  = Table.SelectRows(stg_BLS, each Text.End([area_fips], 3) = "000" and Text.Start([area_fips], 2) <> "US"),
    AddFips = Table.AddColumn(States, "StateFIPS", each Number.From(Text.Start([area_fips], 2)), Int64.Type),
    Joined  = Table.Join(AddFips, "StateFIPS", Table.SelectColumns(DimState, {"StateFIPS", "State"}), "StateFIPS", JoinKind.Inner),
    Capped  = Table.SelectRows(Joined, each [Year] <= param_LastYear)
in
    Capped
