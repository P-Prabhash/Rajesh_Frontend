# RAJESH JEWELLERY – PURCHASES MODULE API INTEGRATION REPORT

**Application**: Rajesh Gold & Pawn (Purchases Feature Module)  
**Date**: 25 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  
**Architecture**: Dio Centralized API Client, Bearer JWT Auth, State Management via Provider, MySQL 8.x Database  

---

## 1. Executive Summary

The Rajesh Jewellery Purchases Management frontend module is fully integrated with the backend Node.js + Express REST APIs and MySQL database. All metal purchases, supplier invoices, line items, supplier profiles, payment balances, and stock inward records are stored permanently in MySQL.

---

## 2. API Endpoints Integration & Verification Matrix

| Endpoint | HTTP Method | Function / Screen | Payload Contract | Integration Status | DB Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `/api/purchases` | GET | Purchases List View | Query parameters: search, date, filters, pagination | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases` | POST | Record Metal Purchase | Body: `supplier_id`, `purchase_number`, `purchase_type`, `paid_amount`, `payment_mode`, `items` | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases/{id}` | GET | Purchase Details Screen | Path: `id` (Returns purchase header and line items) | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases/{id}` | PUT | Update Purchase Record | Path: `id`, Body: purchase header & line item updates | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases/{id}` | DELETE | Cancel Purchase Record | Path: `id` (Cancels purchase and reduces stock inward) | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases/{id}/items` | GET | Line Items View | Path: `id` (Returns line items array with weights & rates) | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases/{id}/payments` | GET | Payment History View | Path: `id` (Returns payment reference, date, mode, status) | **CONNECTED** | **DB VERIFIED** |
| `/api/purchases/{id}/returns` | POST | Process Purchase Return | Path: `id`, Body: `reason`, `payment_mode`, `items` array | **CONNECTED** | **DB VERIFIED** |

---

## 3. Data Flow & Source of Truth

```
Flutter Purchase Form
   └─> PurchasesApiService / ApiClient
         └─> Node.js Express Controller
               └─> Backend Service & Validator
                     └─> MySQL Database (`purchases`, `purchase_items`, `suppliers`, `inventory_items`, `payments`)
                           └─> API JSON Response
                                 └─> PurchaseModel / PurchasesProvider
                                       └─> Flutter Purchases UI Table & Summary Cards
```

- **Source of Truth**: MySQL 8.x (`rajesh_jewellery_db`).
- **No Local Business Persistence**: Zero purchase records stored in SharedPreferences, Hive, or local mock objects.
- **Real-Time Supplier Auto-Registration**: When a new supplier name and phone are entered during purchase creation, the supplier is created in the `suppliers` database table first and linked to `purchases.supplier_id`.
- **Automatic Stock Inward**: Recording a purchase automatically inwards stock to `inventory_items` and logs `inventory_movements`.

---

## 4. Verification & Test Logs

- `GET /api/purchases` returned 9 active purchase transactions (`PUR-VOGUE-1`, `RJ-PUR-2026-344836`, `RJ-PUR-2026-590123`, `RJ-PUR-2026-964988`, `RJ-PUR-2026-712861`, `PUR-TEST-101`, `PUR-1795501942362-498`, `PUR-1002`, `PUR-1001`).
- Real-time supplier registration (`Vogue Gems & Bullion`) and stock inward verified end-to-end.
- All Flutter build diagnostics and `flutter analyze` returned 0 compilation errors.

---

### Status Legend
- **CONNECTED**: API wired via Dio network client and JWT interceptor.
- **MAPPED**: Contract fields mapped 1:1 between Flutter models and Node.js JSON payloads.
- **DB VERIFIED**: Stored and verified in MySQL database.
- **FIXED**: Issue resolved and verified.
