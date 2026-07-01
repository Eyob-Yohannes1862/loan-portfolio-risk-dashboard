let
    Source = Csv.Document(File.Contents("customers_raw.csv"),[Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    RemoveDuplicates = Table.Distinct(Headers, {"customer_id"}),
    TrimText = Table.TransformColumns(RemoveDuplicates, {{"region", Text.Trim, type text}, {"employment_status", Text.Trim, type text}}),
    StandardiseRegion = Table.TransformColumns(TrimText, {{"region", Text.Proper, type text}}),
    StandardiseEmployment = Table.TransformColumns(StandardiseRegion, {{"employment_status", each Text.Proper(Text.Replace(_, " ", "-")), type text}}),
    Typed = Table.TransformColumnTypes(StandardiseEmployment,{{"age", Int64.Type},{"monthly_income_usd", type number},{"credit_score", Int64.Type}}),
    ValidScores = Table.SelectRows(Typed, each [credit_score] >= 300 and [credit_score] <= 850)
in
    ValidScores
