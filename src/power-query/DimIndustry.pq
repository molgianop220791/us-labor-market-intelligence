// Dimension: ten BLS supersectors
let
    Source = #table(
        type table [IndustryCode = Int64.Type, Industry = text, Sector = text, IndustrySort = Int64.Type],
        {
            {1011, "Natural Resources",      "Goods-producing",   1},
            {1012, "Construction",           "Goods-producing",   2},
            {1013, "Manufacturing",          "Goods-producing",   3},
            {1021, "Trade & Transportation", "Service-providing", 4},
            {1022, "Information",            "Service-providing", 5},
            {1023, "Finance",                "Service-providing", 6},
            {1024, "Business Services",      "Service-providing", 7},
            {1025, "Education & Health",     "Service-providing", 8},
            {1026, "Leisure & Hospitality",  "Service-providing", 9},
            {1027, "Other Services",         "Service-providing", 10}
        })
in
    Source
