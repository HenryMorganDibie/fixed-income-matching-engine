SELECT I.ClientName, C.Cusip, C.Description, C.[Tranch Type] AS InvType, I.TrancheType AS ReqType, C.CPN, C.Price, IIf(C.CPN BETWEEN I.CouponMin AND I.CouponMax, "MATCH", "OUT") AS CpnMatch, IIf(C.[Tranch Type] LIKE "*" & I.TrancheType & "*", "MATCH", "NO") AS TypeMatch, IIf((C.CPN BETWEEN I.CouponMin AND I.CouponMax) AND (C.[Tranch Type] LIKE "*" & I.TrancheType & "*"), "MATCH", "OUTMATCH") AS Status
FROM tblInquiries AS I, tblCMO AS C
WHERE (C.CPN BETWEEN I.CouponMin - 1 AND I.CouponMax + 1);
