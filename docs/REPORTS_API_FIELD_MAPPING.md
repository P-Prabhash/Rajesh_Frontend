# RAJESH JEWELLERY – REPORTS API FIELD MAPPING SPECIFICATION

**Application**: Rajesh Gold & Pawn (Reports & Analytics Module)  
**Date**: 25 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  

---

## 1. Dashboard Summary Report Mappings (`GET /api/reports/dashboard`)

| Dashboard Card Title | JSON Payload Path | MySQL Source Table / Column | Data Type |
| :--- | :--- | :--- | :--- |
| **Total Sales** | `data.sales.total_sales_amount` | `sales.total_amount` | `DECIMAL` -> `double` |
| **Total Purchases** | `data.purchases.total_purchase_expenditure` | `purchases.total_amount` | `DECIMAL` -> `double` |
| **Payments Received** | `data.payments.total_customer_receipts` | `payments.amount` | `DECIMAL` -> `double` |
| **Outstanding Balance** | `data.sales.total_pending_amount` | `sales.balance_amount` | `DECIMAL` -> `double` |
| **Transactions Count** | `data.sales.total_sales_count` | `sales.id` (COUNT) | `INT` |

---

## 2. Profit & Loss Report Mappings (`GET /api/reports/profit-loss`)

| P&L Statement Line | JSON Payload Field | Calculation Source | Data Type |
| :--- | :--- | :--- | :--- |
| **Gross Sales Revenue** | `data.revenue.grossRevenue` | `subtotal + making_charges + wastage_amount` | `double` |
| **Cost of Goods Sold (COGS)** | `data.costOfGoodsSold` | `sale_items` JOIN `inventory_items.purchase_cost` | `double` |
| **Discounts Given** | `data.discountsGiven` | `sales.discount_amount` | `double` |
| **Gross Profit** | `data.grossProfit` | `grossRevenue - COGS` | `double` |
| **Net Operating Profit** | `data.netOperatingProfit` | `grossProfit - discountsGiven` | `double` |
| **Tax Collected** | `data.taxCollected` | `sales.tax_amount` | `double` |

---

## 3. CSV Export Parameters & Filename Specification (`GET /api/reports/export`)

- **Query Parameter**: `type` (`daily-sales`, `purchases`, `inventory`, `profit-loss`)
- **Format**: `format=csv`
- **Response Header**: `Content-Disposition: attachment; filename="report_<type>_<timestamp>.csv"`
- **Filename Output**: `report_daily-sales_1795597451508.csv`
