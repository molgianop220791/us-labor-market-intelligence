// Control: lab file against BLS
let
    // Control: does every lab row equal the published BLS value?
    BLS    = Table.RenameColumns(Table.SelectColumns(stg_BLS_State, {"Year", "StateFIPS", "IndustryCode", "Establishments", "Employees", "AvgWage"}), {{"Year", "Y2"}, {"StateFIPS", "S2"}, {"IndustryCode", "I2"}, {"Establishments", "E2"}, {"Employees", "P2"}, {"AvgWage", "W2"}}),
    Joined = Table.Join(stg_Lab, {"Year", "StateFIPS", "IndustryCode"}, BLS, {"Y2", "S2", "I2"}, JoinKind.LeftOuter),
    Test   = Table.AddColumn(Joined, "Match", each if [Establishments] = [E2] and [Employees] = [P2] and [Avg Annual Wage] = [W2] then 1 else 0, Int64.Type),
    Result = Table.Group(Test, {"Year"}, {{"LabRows", each Table.RowCount(_), Int64.Type}, {"MatchedRows", each List.Sum([Match]), Int64.Type}})
in
    Table.Sort(Result, {{"Year", Order.Ascending}})
