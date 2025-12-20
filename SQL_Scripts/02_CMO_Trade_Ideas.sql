SELECT A.dac_name1 AS AccountName, I.Cusip, I.Description, I.CPN AS Coupon, I.Price, I.WALA, I.TrancheType
FROM tblCMO_Inventory AS I, tblAccountPreferences AS P, tblAccounts AS A
WHERE Val(P.bac_refnum) = A.bac_refnum
    AND P.SecurityType = "CMO"
    AND I.CPN >= P.MinCoupon 
    AND I.CPN <= P.MaxCoupon
    AND I.Price <= P.MaxPrice
    AND (I.WALA >= Nz(P.MinWALA, 0))
    AND (I.WALA <= Nz(P.MaxWALA, 9999))
    AND (I.TrancheType = P.TrancheType OR P.TrancheType IS NULL);
