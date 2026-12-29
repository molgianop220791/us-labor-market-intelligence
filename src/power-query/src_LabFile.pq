// Bronze: lab file, extract only
let
    Source   = Excel.Workbook(File.Contents(param_DataFolder & "US_Labor_Statistics.xlsx"), null, true),
    Data     = Source{[Item="Data", Kind="Sheet"]}[Data],
    Promoted = Table.PromoteHeaders(Data, [PromoteAllScalars=true])
in
    Promoted
