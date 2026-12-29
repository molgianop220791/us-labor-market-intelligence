// Silver: lab file typed and keyed
let
    Source  = src_LabFile,
    Trimmed = Table.TransformColumns(Source, {{"Industry", Text.Trim, type text}, {"State", Text.Trim, type text}}),
    // Locale is explicit: on an Indonesian Windows a decimal point would otherwise be read as a thousands separator
    Typed   = Table.TransformColumnTypes(Trimmed, {{"Year", Int64.Type}, {"Establishments", Int64.Type}, {"Employees", Int64.Type}, {"Avg Annual Wage", Int64.Type}}, "en-US"),
    // Left joins on purpose: an unmatched name stays visible as null instead of disappearing
    JoinInd = Table.NestedJoin(Typed, {"Industry"}, DimIndustry, {"Industry"}, "Ind", JoinKind.LeftOuter),
    AddCode = Table.ExpandTableColumn(JoinInd, "Ind", {"IndustryCode"}),
    JoinSt  = Table.NestedJoin(AddCode, {"State"}, DimState, {"State"}, "St", JoinKind.LeftOuter),
    AddFips = Table.ExpandTableColumn(JoinSt, "St", {"StateFIPS"})
in
    AddFips
