SELECT P.Ticker, P.Price AS Handle, P.[32nds], D.[Drop], (P.Price + (P.[32nds] / 32) - D.[Drop]) AS DecimalPrice
FROM tblTBA_Prices AS P INNER JOIN tblTBA_Drops AS D ON P.Ticker = D.Ticker;
