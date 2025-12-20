SELECT 
    A.dac_name1 AS AccountName, 
    I.Cusip, 
    I.Ticker, 
    I.Coupon, 
    I.WALA,
    Int(T.DecimalPrice + (Val(Replace(Nz(I.Spread,0),"+",""))/32)) & "-" & 
    Format(Round(((T.DecimalPrice + (Val(Replace(Nz(I.Spread,0),"+",""))/32)) - 
    Int(T.DecimalPrice + (Val(Replace(Nz(I.Spread,0),"+",""))/32))) * 32, 0), "00") AS Calculated_Price
FROM 
    tblMBS_Inventory AS I, 
    qry_TBA_Calculated AS T, 
    tblAccountPreferences AS P, 
    tblAccounts AS A
WHERE 
    I.Ticker = T.Ticker
    AND Val(P.bac_refnum) = A.bac_refnum
    AND P.SecurityType = "MBS"
    AND I.Coupon >= P.MinCoupon AND I.Coupon <= P.MaxCoupon
    AND (I.WALA >= Nz(P.MinWALA, 0));