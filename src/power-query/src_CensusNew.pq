// Bronze: Census population, vintage 2024
let
    Source   = Csv.Document(File.Contents(param_DataFolder & "census_NST-EST2024-ALLDATA.csv"), [Delimiter=",", Encoding=1252]),
    Promoted = Table.PromoteHeaders(Source)
in
    Promoted
