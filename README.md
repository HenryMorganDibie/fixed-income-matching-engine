# Fixed-Income Matching Engine

A relational database solution designed to automate the matching of MBS (Mortgage-Backed Securities) and CMO (Collateralized Mortgage Obligations) inventory against specific institutional investment mandates.

## Project Goal
To eliminate manual filtering of bond inventories by creating a SQL-driven engine that calculates real-time pricing from TBA benchmarks and applies complex compliance filters (WALA, Coupon, Price) automatically.

## Dashboard & Visual Results

### 1. Unified Trade Idea Dashboard
The central command center where market data, inventory, and client mandates converge. This view demonstrates the relational link between account preferences (bottom pane) and eligible MBS/CMO trade ideas.

![Trade Idea Dashboard](Screenshots/Trade%20Idea%20Dashboard%20view.JPG)

### 2. Automated MBS Pricing & Filtering
This view showcases the "Spread-to-Price" engine. Prices are dynamically calculated in 32nds based on TBA benchmarks and filtered by WALA (Weighted Average Loan Age) constraints.

![MBS Results](Screenshots/MBS%20results.JPG)

### 3. CMO Compliance Matching
Example of the engine identifying a "Seasoned" CMO (127 WALA) that meets the client's specific age and price mandate while automatically excluding newer production.

![CMO Results](Screenshots/CMO%20results.JPG)

## Key Features
- **Dynamic MBS Pricing:** Automates the "Spread-to-Price" conversion by joining inventory to TBA market benchmarks.
- **Pre-Trade Compliance:** Multi-factor filtering including WALA floors (e.g., 40+ WALA) and Coupon ceilings.
- **Relational Architecture:** Bridges three disparate data sources: Market Data, Inventory, and Client Preferences.

## Technical Stack
- **Database:** Microsoft Access (.accdb)
- **Engine:** SQL (Access Dialect)
- **Deployment:** Integrated Navigation Forms for Sales/Trading desk use.

## How to Use
1. **Update Benchmarks:** Update `tblTBA_Prices` with current market handles and drops.
2. **Define Mandates:** Enter client requirements (MinWALA, MaxPrice, Coupon range) in `tblAccountPreferences`.
3. **Generate Ideas:** Run `qry_Trade_Ideas_MBS_Final` to generate a live "Run Sheet" of eligible, compliant trade ideas.