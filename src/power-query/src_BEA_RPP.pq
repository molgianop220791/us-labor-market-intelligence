// Bronze: BEA regional price parities
let
    Source   = Csv.Document(File.Contents(param_DataFolder & "bea_SARPP_STATE_2008_2025.csv"), [Delimiter=",", Encoding=1252, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source)
in
    Promoted
