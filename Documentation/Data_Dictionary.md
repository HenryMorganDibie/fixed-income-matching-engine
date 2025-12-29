# MBS/CMO Matching Engine

## Overview

This database is designed to automate the matching of Fixed Income inventory (Pools and CMOs) against client inquiries. It uses relational mapping to connect raw inventory data to specific sales coverage and provides real-time pricing based on TBA market levels.

---

## 1. Table: `tblInventory`

*Purpose: Stores current residential mortgage-backed security (MBS) pool inventory.*

| Field Name | Data Type | Description |
| --- | --- | --- |
| **Cusip** | Text (9) | Unique identifier for the security. Primary Key for matching. |
| **Ticker** | Text | The collateral type (e.g., FNCL, G2SF). Used for mapping to TBAs. |
| **Pool ID** | Text | The specific pool number. |
| **Coupon** | Decimal | The interest rate of the bond (e.g., 5.5). |
| **WALA** | Number | Weighted Average Loan Age. Used to determine seasoning matches. |
| **Current Face** | Currency | The current outstanding principal balance. |

---

## 2. Table: `tblCMO`

*Purpose: Stores Structured Product (CMO) inventory.*

| Field Name | Data Type | Description |
| --- | --- | --- |
| **Cusip** | Text (9) | Unique identifier for the CMO tranche. |
| **Description** | Text | Full name of the bond (e.g., FNR 2023-45 AB). |
| **TrancheType** | Text | The structure of the bond (e.g., PAC, SEQ, VADM, AD). |
| **Coupon** | Decimal | The interest rate of the tranche. |
| **Price** | Decimal | The static price for the CMO (Manual entry or import). |

---

## 3. Table: `tblInquiries`

*Purpose: Stores the "Buy Side" mandates for clients.*

| Field Name | Data Type | Description |
| --- | --- | --- |
| **ClientName** | Text | The name of the institution (Must match `tblAccountMapping`). |
| **Ticker** | Text | The collateral type they are looking for (e.g., FNCL). |
| **CouponMin** | Decimal | The lowest coupon acceptable for this inquiry. |
| **CouponMax** | Decimal | The highest coupon acceptable for this inquiry. |
| **WALAMin** | Number | The minimum seasoning (WALA) required for a "MATCH." |
| **TrancheType** | Text | Specific structure requested (Leave blank for Pools). |
| **Spread** | Number | The payup/spread over TBA (in 32nds) for the client's bid. |
| **Notes** | Text | Sales "color" or specific instructions for the trade. |

---

## 4. Table: `tblTBALevels`

*Purpose: The "Pricing Engine" for the database.*

| Field Name | Data Type | Description |
| --- | --- | --- |
| **Ticker** | Text | The TBA product (e.g., FNCL). |
| **Coupon** | Decimal | The coupon level. |
| **PriceHandle** | Number | The big figure of the price (e.g., 101). |
| **PriceTicks** | Number | The 32nds of the price (e.g., 24). |

---

## 5. Table: `tblAccounts` & `tblAccountMapping`

*Purpose: Connects clients to the internal Sales Desk.*

| Field Name | Data Type | Description |
| --- | --- | --- |
| **sap_fullname** | Text | The actual name of the Sales Representative. |
| **dac_name1** | Text | The internal placeholder name for the account. |
| **RealName** | Text | The client's formal name used in the inventory/inquiry tables. |

---

## 6. Query: `qry_DailyBlast_Master`

*Purpose: The final output logic that combines all tables.*

* **Status Logic:**
* **MATCH:** Bond meets Ticker, Coupon Range, and WALA requirement.
* **Low WALA:** Ticker and Coupon match, but bond is too young for the client.
* **OUTMATCH:** Ticker and Coupon match, but Tranche Type is different.


* **Pricing Math:** * Calculated as: `(PriceHandle + (PriceTicks / 32)) + (ClientSpread / 32)`.
* Displays in standard 1/32nd bond format (e.g., `101-24`).



---

## 7. Macro: `mcr_ExportBlast`

*Purpose: Automates the export process.*

* **Action:** Runs the `qry_DailyBlast_Master`.
* **Output:** Generates an Excel file formatted for the Sales Desk.
* **Location:** Saved to the user's local directory (as defined in the macro arguments).