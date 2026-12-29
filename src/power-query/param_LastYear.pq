// Parameter: last year used in the fact table
let
    Source = Number.From(Excel.CurrentWorkbook(){[Name="pLastYear"]}[Content]{0}[Column1])
in
    Source
