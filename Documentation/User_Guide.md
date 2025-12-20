# User Guide: Fixed-Income Matching Engine

## Overview

This tool is designed to identify "Trade Ideas" by matching live inventory against specific client mandates. It automates the pricing of MBS pools using TBA benchmarks and filters CMOs based on structural characteristics.

---

## 1. Daily Workflow

To ensure the dashboard reflects current market conditions, follow these three steps every morning:

### Step A: Update Market Pricing

1. Open **`tblTBA_Prices`**.
2. Update the `Price` (Handle) and `Drop` for the current month's settlement.
* *Example:* For **FNCL 5.0**, if the handle is 102 and the drop is 8/32nds, ensure the record reflects these values.



### Step B: Refresh Inventory

1. Import or paste new bond listings into **`tblMBS_Inventory`** and **`tblCMO_Inventory`**.
2. **Crucial:** Ensure the `Ticker` field (e.g., `FNCL 5.0` or `FNCI 4.5`) matches the ticker in the pricing table to enable the automated price calculation.
3. Enter the **WALA** (Weighted Average Loan Age) for new pools to satisfy age-restricted mandates.

### Step C: Set Client Mandates

1. Open **`tblAccountPreferences`**.
2. Locate the client (e.g., **Inv Mgr 1**).
3. Adjust the filters:
* **MinWALA**: Set to `40` to target seasoned collateral.
* **MaxPrice**: Set to `105` to avoid high-premium pools.
* **TrancheType**: (For CMOs) Enter `PAC`, `SEQ`, or `Z` to filter by structure.



---

## 2. Using the Dashboard

The **`Trade_Idea_Dashboard`** is a real-time view.

* **Top Pane (MBS):** Shows pools that meet the coupon and WALA requirements, with the price automatically calculated as: .
* **Middle Pane (CMO):** Displays tranches matching the client's structural and price preferences.
* **Bottom Pane (Preferences):** Allows you to tweak a client's "Buy-Side" constraints on the fly without leaving the screen.

---

## 3. Technical Troubleshooting

* **Bond is missing from results:** Check if the bond's WALA is lower than the `MinWALA` in preferences, or if the `Ticker` name has a typo.
* **Price is #Error:** Ensure the `Spread` in the inventory table is a number and doesn't contain non-numeric characters other than a "+" sign.