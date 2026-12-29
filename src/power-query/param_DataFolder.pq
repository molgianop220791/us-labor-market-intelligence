// Parameter: data folder
let
    // Path lives in the Settings sheet (named range pDataFolder), never hard-coded in a query
    Source = Excel.CurrentWorkbook(){[Name="pDataFolder"]}[Content]{0}[Column1]
in
    Source
