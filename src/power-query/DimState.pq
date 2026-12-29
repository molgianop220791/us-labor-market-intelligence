// Dimension: 48 states with Census region and division
let
    LabStates = List.Buffer(List.Distinct(List.Transform(src_LabFile[State], Text.Trim))),
    Regions   = [1 = "Northeast", 2 = "Midwest", 3 = "South", 4 = "West"],
    Divisions = {"New England", "Middle Atlantic", "East North Central", "West North Central", "South Atlantic", "East South Central", "West South Central", "Mountain", "Pacific"},
    Kept      = Table.SelectRows(src_CensusOld, each List.Contains(LabStates, [NAME])),
    Shaped    = Table.FromRecords(Table.TransformRows(Kept, each [
                    StateFIPS = Number.From([STATE]),
                    State     = [NAME],
                    Region    = Record.Field(Regions, Text.From(Number.From([REGION]))),
                    Division  = Divisions{Number.From([DIVISION]) - 1}]),
                    type table [StateFIPS = Int64.Type, State = text, Region = text, Division = text]),
    Sorted    = Table.Sort(Shaped, {{"State", Order.Ascending}})
in
    Sorted
