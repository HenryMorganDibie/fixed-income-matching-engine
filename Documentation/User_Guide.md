# Daily Blast Matching Engine

## Introduction

This tool automates the process of matching your daily MBS/CMO inventory against client inquiries. It calculates real-time pricing for pools based on TBA marks and exports a clean lead list for the sales desk.

---

## Getting Started

To ensure the engine runs correctly, perform the following initial setup:

1. **Open `tblAccounts**`: Enter the names of your Sales Representatives in the `sap_fullname` column.
2. **Open `tblAccountMapping**`: Link your clients to the specific Sales Rep who covers them.

---

## Daily Workflow

Follow these steps every morning to generate the Daily Blast:

### 1. Update Inventory

* Open **`tblInventory`** (for Pools) and **`tblCMO`** (for Structured Products).
* Highlight and delete old records.
* Paste in your new inventory runs. Ensure headers align with the table columns.

### 2. Update Market Levels

* Open **`tblTBALevels`**.
* Enter the current **PriceHandle** (big figure) and **PriceTicks** (32nds) for each coupon.
* *Example:* For a price of , enter `101` in Handle and `24.5` in Ticks.

### 3. Review Client Inquiries

* Open **`tblInquiries`**.
* Add new "Axes" or update existing mandates (Min/Max Coupon, Min WALA, etc.).
* **Save all tables (`Ctrl + S`) and close them before proceeding.**

### 4. Generate the Export

* Locate the **Macros** section in the left-hand navigation pane.
* Double-click **`mcr_ExportBlast`**.
* An Excel file will be generated in your designated folder containing all prioritized leads.

---

## Understanding the Results

The exported Excel sheet categorizes matches into three tiers:

| Status | Meaning | Sales Action |
| --- | --- | --- |
| **MATCH** | Perfectly hits Client Coupon and WALA requirements. | **Primary Lead:** Call immediately. |
| **Low WALA** | Coupon is correct, but the bond is too "new" (low seasoning). | **Secondary Lead:** Check if client has flexibility on age. |
| **OUTMATCH** | Coupon fits, but the bond structure (Tranche Type) differs. | **Soft Lead:** Mention as an alternative to standard pools. |

---

## Troubleshooting & Maintenance

### "Check Mkt" appears in the Price column

This means you are holding a bond with a coupon that isn't listed in your `tblTBALevels`.

* **Fix:** Add the coupon and its current TBA mark to the table and re-run the macro.

### The Macro won't run / Error Messages

* **Check for Open Files:** Ensure the previous "Daily Blast" Excel file is closed. Access cannot overwrite a file that is currently open in Excel.
* **Check Table Names:** Ensure you haven't renamed any table headers.

### Database is sluggish

If you have been pasting large amounts of data for several weeks, the file may need to be "cleaned."

* **Fix:** Go to **Database Tools** > **Compact and Repair Database**.