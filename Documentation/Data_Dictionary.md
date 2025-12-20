# Data Dictionary & Logic Definitions

## Core Tables

### 1. tblMBS_Inventory / tblCMO_Inventory
The master list of tradable assets.
- **Cusip:** Unique 9-character identifier for the security.
- **Ticker:** The product type (e.g., FNCL for 30yr, FNCI for 15yr).
- **Spread:** The "Payup" over the TBA benchmark (input in 32nds).
- **WALA:** Weighted Average Loan Age. Represents the age of the underlying mortgages.

### 2. tblTBA_Prices
Market data used as a benchmark for pricing.
- **Price:** The "Handle" or base price of the TBA.
- **Drop:** The price adjustment for the specific settlement month.

### 3. tblAccountPreferences
The "Mandate" or "Constraint" table.
- **MinWALA:** The minimum age of loans required by the client (e.g., "40+ WALA" for convexity protection).
- **MaxPrice:** The price ceiling to prevent buying at a significant premium.

---

## Logic & Calculations

### Price Calculation Formula
The engine converts spread-based pricing into a dollar price (in 32nds) using the following SQL logic:
$Price = (TBA\_Price - Drop) + (Spread / 32)$

### The Matching Engine
The engine uses an `INNER JOIN` on the `Ticker` field to ensure that 15-year bonds are only ever priced against 15-year benchmarks, preventing mispricing across different collateral types.