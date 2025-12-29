SELECT I.ClientName, I.Ticker AS ClientAskedFor, T.Ticker AS BenchmarkUsed, T.Coupon AS TBACoupon, I.WALAMin & "+" AS WALA_Req, Int(T.PriceHandle + (T.PriceTicks/32) + (I.Spread/32)) & "-" & 
    Format(((T.PriceHandle + (T.PriceTicks/32) + (I.Spread/32)) - Int(T.PriceHandle + (T.PriceTicks/32) + (I.Spread/32))) * 32, "00") AS Price
FROM (tblInquiries AS I INNER JOIN tblCollateralMapping AS M1 ON I.Ticker = M1.Ticker) INNER JOIN tblTBALevels AS T ON (T.Coupon <= I.CouponMax) AND (T.Coupon >= I.CouponMin);
