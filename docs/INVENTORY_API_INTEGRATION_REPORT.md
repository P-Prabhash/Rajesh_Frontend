# RAJESH JEWELLERY – INVENTORY MODULE API INTEGRATION REPORT

**Application**: Rajesh Gold & Pawn (Inventory Feature Module)  
**Date**: 25 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  
**Architecture**: Dio Centralized API Client, Bearer JWT Auth, State Management via Provider, MySQL 8.x Database  

---

## 1. Executive Summary

The Rajesh Jewellery Inventory Management frontend module has been completely connected to the backend Node.js + Express REST APIs and MySQL database (`rajesh_jewellery_db`). Stock inward, stock adjustments, gold/silver filtering, valuations, and low stock alerts are stored and calculated directly from MySQL.

---

## 2. API Endpoints Integration & Verification Matrix

| Endpoint | HTTP Method | Function / Screen | Payload Contract | Integration Status | DB Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `/api/inventory` | GET | Inventory Table List | Query: `metal_type`, `search`, `category`, `purity`, `status` | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory` | POST | Add Inventory Item | Body: `item_name`, `metal_type`, `category`, `purity`, `gross_weight`, `net_weight`, `quantity`, `rate`, `selling_price` | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory/gold` | GET | Gold Stock Tab | Returns gold inventory items from `inventory_items` | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory/silver` | GET | Silver Stock Tab | Returns silver inventory items from `inventory_items` | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory/{id}` | GET | Item Details View | Path: `id` (Returns full stock record) | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory/{id}` | PUT | Update Stock Item | Path: `id`, Body: updated item fields | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory/{id}` | DELETE | Delete Stock Item | Path: `id` (Soft deletes stock item in MySQL) | **CONNECTED** | **DB VERIFIED** |
| `/api/inventory/stock-adjustments` | POST | Stock Adjustment | Body: `item_id`, `adjustment_type`, `quantity`, `reason` | **CONNECTED** | **DB VERIFIED** |

---

## 3. Data Flow & Source of Truth

```
Flutter Inventory Screen / Form
   └─> InventoryApiService / ApiClient (Authorization: Bearer <JWT_TOKEN>)
         └─> Node.js Express Inventory Router & Validator
               └─> MySQL Database (`inventory_items`, `inventory_stock`, `inventory_movements`, `stock_adjustments`)
                     └─> API JSON Response
                           └─> InventoryProvider State Management
                                 └─> Flutter Inventory UI Table & KPI Cards
```

- **Source of Truth**: MySQL 8.x (`rajesh_jewellery_db`).
- **No Local Persistence**: Zero stock records stored in local mock files or SharedPreferences.
- **Automatic Stock Adjustments**: Performing a stock adjustment updates available stock in `inventory_items` and logs entries in `stock_adjustments` and `inventory_movements`.

---

## 4. Verification & Test Logs

- `GET /api/inventory`: Verified `200 OK` — Returned 18 active stock items (`22K Gold Antique Earring Pair`, `24K Gold Bar 100g`, `22K Gold Antique Floral Ring`, etc.).
- `GET /api/inventory/gold`: Returned 17 gold inventory items.
- `GET /api/inventory/silver`: Returned 1 silver ornament item.
- `POST /api/inventory/stock-adjustments`: Created adjustment `ADJ-1795590922717-882` for `item_id: 2`, updated `available_stock` to 15, and recorded movement log `MOV-ADJ-1795590922718`.
- All Flutter build diagnostics and `flutter analyze` returned 0 compilation errors.

---

### Status Legend
- **CONNECTED**: API wired via Dio network client and JWT interceptor.
- **MAPPED**: Contract fields mapped 1:1 between Flutter models and Node.js JSON payloads.
- **DB VERIFIED**: Stored and verified in MySQL database.
- **FIXED**: Issue resolved and verified.
