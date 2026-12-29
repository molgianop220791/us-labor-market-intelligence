// Fact: population and price level per state and year
let
    fnUnpivot = (t as table, firstYear as number, lastYear as number) as table =>
        let
            Cols  = List.Transform({firstYear..lastYear}, each "POPESTIMATE" & Text.From(_)),
            Slim  = Table.SelectColumns(t, {"STATE"} & Cols),
            Long  = Table.UnpivotOtherColumns(Slim, {"STATE"}, "Attr", "Population"),
            Yr    = Table.AddColumn(Long, "Year", each Number.From(Text.End([Attr], 4)), Int64.Type),
            Typed = Table.TransformColumnTypes(Yr, {{"STATE", Int64.Type}, {"Population", Int64.Type}}, "en-US")
        in
            Table.RenameColumns(Table.RemoveColumns(Typed, {"Attr"}), {{"STATE", "StateFIPS"}}),
    Pop      = Table.Combine({fnUnpivot(src_CensusOld, 2017, 2019), fnUnpivot(src_CensusNew, 2020, 2024)}),
    PopState = Table.Join(Pop, "StateFIPS", Table.SelectColumns(DimState, {"StateFIPS"}), "StateFIPS", JoinKind.Inner),
    RppAll   = Table.SelectRows(src_BEA_RPP, each Text.Trim([LineCode] ?? "") = "1"),
    YearCols = List.Select(Table.ColumnNames(RppAll), each try Number.From(_) >= 2017 otherwise false),
    RppLong  = Table.UnpivotOtherColumns(Table.SelectColumns(RppAll, {"GeoFIPS"} & YearCols), {"GeoFIPS"}, "YearText", "RPP"),
    RppKey   = Table.AddColumn(RppLong, "RFips", each Number.From(Text.Start(Text.Select([GeoFIPS], {"0".."9"}), 2)), Int64.Type),
    RppTyped = Table.TransformColumnTypes(RppKey, {{"YearText", Int64.Type}, {"RPP", type number}}, "en-US"),
    RppSlim  = Table.RenameColumns(Table.SelectColumns(RppTyped, {"RFips", "YearText", "RPP"}), {{"YearText", "RYear"}}),
    Joined   = Table.Join(PopState, {"StateFIPS", "Year"}, RppSlim, {"RFips", "RYear"}, JoinKind.LeftOuter),
    Capped   = Table.SelectRows(Joined, each [Year] <= param_LastYear),
    WithName = Table.Join(Capped, "StateFIPS", Table.SelectColumns(DimState, {"StateFIPS", "State"}), "StateFIPS", JoinKind.Inner),
    Final    = Table.Sort(Table.SelectColumns(WithName, {"Year", "StateFIPS", "State", "Population", "RPP"}), {{"Year", Order.Ascending}, {"StateFIPS", Order.Ascending}})
in
    Final
