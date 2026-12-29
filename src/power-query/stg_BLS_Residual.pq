// Silver: withheld cells recovered from the national total
let
    // BLS withholds a few cells for confidentiality but still publishes the national total.
    // National total - all published states = exact total of the hidden states. It is shared out by last year's split.
    Areas    = Table.SelectRows(stg_BLS, each Text.Start([area_fips], 2) <= "56" and [Year] <= param_LastYear),
    WithFips = Table.Buffer(Table.AddColumn(Areas, "StateFIPS", each Number.From(Text.Start([area_fips], 2)), Int64.Type)),
    Scope    = List.Buffer(DimState[StateFIPS]),
    Grouped  = Table.Group(WithFips, {"Year", "IndustryCode"}, {
                  {"PubEmp",   each List.Sum([Employees]),  type number},
                  {"PubWages", each List.Sum([TotalWages]), type number},
                  {"Hidden",   each Table.SelectRows(_, (r) => r[IsSuppressed]), type table}}),
    Usable   = Table.SelectRows(Grouped, each [Year] > List.Max(src_LabFile[Year]) and Table.RowCount([Hidden]) > 0 and List.ContainsAll(Scope, [Hidden][StateFIPS])),
    US       = Table.Buffer(Table.SelectRows(stg_BLS, each [area_fips] = "US000")),
    Alloc    = Table.AddColumn(Usable, "Rows", (g) =>
        let
            Tot   = Table.SelectRows(US, each [Year] = g[Year] and [IndustryCode] = g[IndustryCode]){0},
            Fips  = g[Hidden][StateFIPS],
            Prior = Table.SelectRows(WithFips, each [Year] = g[Year] - 1 and [IndustryCode] = g[IndustryCode] and List.Contains(Fips, [StateFIPS])),
            PE    = List.Sum(Prior[Employees]),
            PW    = List.Sum(Prior[TotalWages]),
            Rows  = Table.TransformRows(Prior, (p) => [
                        StateFIPS      = p[StateFIPS],
                        Establishments = Table.SelectRows(g[Hidden], each [StateFIPS] = p[StateFIPS])[Establishments]{0},
                        Employees      = Number.Round((Tot[Employees] - g[PubEmp]) * p[Employees] / PE, 0),
                        TotalWages     = Number.Round((Tot[TotalWages] - g[PubWages]) * p[TotalWages] / PW, 0)])
        in
            Table.FromRecords(Rows)),
    Slim     = Table.SelectColumns(Alloc, {"Year", "IndustryCode", "Rows"}),
    Expanded = Table.ExpandTableColumn(Slim, "Rows", {"StateFIPS", "Establishments", "Employees", "TotalWages"}),
    AddWage  = Table.AddColumn(Expanded, "AvgWage", each Number.Round([TotalWages] / [Employees], 0)),
    AddState = Table.Join(AddWage, "StateFIPS", Table.SelectColumns(DimState, {"StateFIPS", "State"}), "StateFIPS", JoinKind.Inner),
    Tagged   = Table.AddColumn(AddState, "Source", each "BLS residual (estimated)", type text)
in
    Tagged
