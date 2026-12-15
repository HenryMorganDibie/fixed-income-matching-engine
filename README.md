# MBS & CMO Inventory Matching Engine

**Version:** 2.0 (Rebuilt for Stability)

## Project Overview

This Microsoft Access-based engine automates the high-volume task of matching bond inventory against client mandates. It processes thousands of records in seconds, calculates pricing based on live TBA marks, and generates a formatted lead list for the Sales Desk.

## Key Features

* **Dual-Asset Matching:** Handles both standard MBS Pools and Structured CMO tranches.
* **Dynamic Pricing:** Automatically calculates pool prices using Handle-Tick TBA logic plus client-specific spreads.
* **Seasoning Logic:** Filters results based on WALA (Weighted Average Loan Age) to ensure mandates are met.
* **Automated Export:** Single-click macro execution that pushes results directly to Excel.

---

## File Structure & Components

The engine is composed of several key tables that Jack must interact with:

| Component | Description |
| --- | --- |
| **tblInventory** | Input table for all MBS Pool runs. |
| **tblCMO** | Input table for all Structured Product runs. |
| **tblInquiries** | Database of client "Axes" and buying mandates. |
| **tblTBALevels** | The pricing engine where daily TBA marks are stored. |
| **tblAccountMapping** | Links clients to specific Sales Representatives. |
| **mcr_ExportBlast** | The macro that runs the logic and generates the report. |

---

## Quick Start (Daily Routine)

To generate the daily lead list, follow these four steps:

1. **Clear & Paste:** Replace old data in `tblInventory` and `tblCMO` with today's runs.
2. **Price:** Update the marks in `tblTBALevels`.
3. **Save:** Press `Ctrl + S` to ensure all data is locked in.
4. **Run:** Double-click `mcr_ExportBlast` in the navigation pane.

---

## Results Interpretation

The engine outputs a `Status` for every potential match to help Sales prioritize their calls:

* **MATCH:** Perfect fit for all client criteria (Ticker, Coupon, WALA).
* **Low WALA:** Right ticker and coupon, but the bond is too new (needs more seasoning).
* **OUTMATCH:** Right ticker and coupon, but the structure (Tranche Type) is a mismatch.

---

## Stability Rules (To Prevent Errors)

To keep the engine running smoothly, Jack must follow these rules:

1. **No Header Changes:** Do not rename column headers (e.g., keep `Cusip` as `Cusip`).
2. **No Open Files:** Ensure the output Excel file is closed before running the macro, or Access will be unable to overwrite it.
3. **Ticker Accuracy:** New collateral types must be added to `tblCollateralMapping` before they will appear in the results.

---

## Technical Support & Maintenance

* **Maintenance:** Use **Database Tools > Compact and Repair** weekly to maintain performance.
* **Pricing Fixes:** If "Check Mkt" appears in the price column, simply add the missing coupon level to `tblTBALevels`.

---

## Scope and Limitations

* **Matching and pricing, not modelling.** Prices are TBA handle plus ticks plus the client's spread in 32nds. The engine does not forecast pay-ups; see the companion `mbs-payup-predictive-model` repository for that.
* **Matching tolerances.** Pool matches use the client's coupon range widened by 0.5 and CMO matches by 1.0, so near misses are surfaced for Sales. Status labels show the exact fit.
* **Legacy queries.** `qry_CalculatedInquiries.sql` and `OLD_qry_FinalPricing.sql` are earlier prototypes kept for reference. The daily blast uses `qry_InventoryMatcher`, `qry_CMOMatcher` and `qry_DailyBlast_Master`.
* **CMO prices are static.** CMO prices are entered or imported, not derived.
* **Data.** Do not commit live inventory, client names or pricing. Check the bundled `matching_engine.accdb` before sharing the repository.

---

### **Developer Note**

*This version was rebuilt to remove complex forms and move logic directly into high-performance SQL queries, ensuring it can handle 5,000+ rows of inventory without lag or crashes.*