SELECT I.ClientName, I.Ticker AS AskedFor, Inv.Cusip, Inv.[Pool ID], Inv.Ticker AS ActualTicker, Inv.Coupon, Inv.WALA AS ActualWALA, I.WALAMin AS RequiredWALA, IIf(Inv.WALA >= I.WALAMin, "MATCH", "Low WALA") AS MatchStatus, IIf(T.PriceHandle Is Null, "Check Mkt", 
        Int(T.PriceHandle + (T.PriceTicks/32) + (I.Spread/32)) & "-" & 
        Format(((T.PriceHandle + (T.PriceTicks/32) + (I.Spread/32)) - 
        Int(T.PriceHandle + (T.PriceTicks/32) + (I.Spread/32))) * 32, "00")
    ) AS CalculatedPrice
FROM (((tblInquiries AS I LEFT JOIN tblCollateralMapping AS M1 ON I.Ticker = M1.Ticker) LEFT JOIN tblCollateralMapping AS M2 ON M1.ProductType = M2.ProductType) LEFT JOIN tblInventory AS Inv ON M2.Ticker = Inv.Ticker) LEFT JOIN tblTBALevels AS T ON (Inv.Ticker = T.Ticker) AND (Inv.Coupon = T.Coupon)
WHERE (Inv.Coupon BETWEEN I.CouponMin - 0.5 AND I.CouponMax + 0.5)
AND Inv.Cusip Is Not Null;
