// Bronze: BLS QCEW yearly files combined from a folder
let
    // Combine every yearly QCEW file found in the folder. Drop a new year in and refresh.
    Files    = Table.SelectRows(Folder.Files(param_DataFolder & "bls_qcew"), each Text.Lower([Extension]) = ".csv"),
    Parsed   = Table.AddColumn(Files, "Data", each Table.PromoteHeaders(Csv.Document([Content], [Delimiter=",", Encoding=65001]))),
    Combined = Table.Combine(Parsed[Data])
in
    Combined
