SELECT 
    A.sap_fullname AS SalesRep,
    M.RealName AS Client,
    IM.Cusip,
    IM.AskedFor & " " & IM.Coupon AS Security,
    "Pool" AS Category,
    IM.MatchStatus AS Status,
    IM.CalculatedPrice AS Price
FROM (tblAccountMapping AS M
INNER JOIN tblAccounts AS A ON M.PlaceholderName = A.dac_name1)
INNER JOIN qry_InventoryMatcher AS IM ON M.RealName = IM.ClientName

UNION ALL SELECT 
    A.sap_fullname AS SalesRep,
    M.RealName AS Client,
    CM.Cusip,
    CM.Description AS Security,
    "CMO" AS Category,
    CM.Status AS Status,
    Format(CM.Price, "0.00") AS Price
FROM (tblAccountMapping AS M
INNER JOIN tblAccounts AS A ON M.PlaceholderName = A.dac_name1)
INNER JOIN qry_CMOMatcher AS CM ON M.RealName = CM.ClientName
ORDER BY Status DESC , SalesRep;
