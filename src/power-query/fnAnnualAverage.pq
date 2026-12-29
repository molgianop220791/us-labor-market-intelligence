// Function: monthly FRED file to annual average
(fileName as text, valueName as text) as table =>
let
    // Reusable: monthly FRED series -> annual average
    Source   = Csv.Document(File.Contents(param_DataFolder & fileName), [Delimiter=",", Encoding=65001]),
    Promoted = Table.PromoteHeaders(Source),
    Renamed  = Table.RenameColumns(Promoted, List.Zip({Table.ColumnNames(Promoted), {"Date", "Value"}})),
    Typed    = Table.TransformColumnTypes(Renamed, {{"Date", type date}, {"Value", type number}}, "en-US"),
    WithYear = Table.AddColumn(Typed, "Year", each Date.Year([Date]), Int64.Type),
    Annual   = Table.Group(WithYear, {"Year"}, {{valueName, each List.Average(List.RemoveNulls([Value])), type number}})
in
    Annual
