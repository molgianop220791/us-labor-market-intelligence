// Bronze: Census population, vintage 2020
let
    Source   = Csv.Document(File.Contents(param_DataFolder & "census_nst-est2020-alldata.csv"), [Delimiter=",", Encoding=1252]),
    Promoted = Table.PromoteHeaders(Source)
in
    Promoted
