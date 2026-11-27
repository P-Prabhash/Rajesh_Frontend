# RAJESH JEWELLERY – PURCHASES API FIELD MAPPING SPECIFICATION

**Application**: Rajesh Gold & Pawn (Purchases Module)  
**Date**: 25 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  

---

## 1. Purchase Header Field Mappings

| Flutter Model Field | API Request/Response JSON Field | Backend Controller/Service Field | MySQL Column | Data Type |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `id` | `id` | `purchases.id` | `INT UNSIGNED` |
| `purchaseNumber` | `purchase_number` | `purchase_number` | `purchases.purchase_number` | `VARCHAR(50)` |
| `supplierId` | `supplier_id` | `supplier_id` | `purchases.supplier_id` | `INT UNSIGNED` |
| `supplierName` | `supplier_name` | `supplier_name` (from JOIN) | `suppliers.name` | `VARCHAR(100)` |
| `supplierMobile` | `supplier_phone` / `supplier_mobile` | `supplier_phone` | `suppliers.phone` | `VARCHAR(20)` |
| `purchaseDate` | `purchase_date` | `purchase_date` | `purchases.purchase_date` | `DATETIME` |
| `purchaseType` | `purchase_type` | `purchase_type` | `purchases.purchase_type` | `ENUM` |
| `supplierInvoiceNumber` | `supplier_invoice_ref` | `supplier_invoice_ref` | `purchases.supplier_invoice_ref` | `VARCHAR(100)` |
| `totalGrossWeight` | `gross_weight` | `gross_weight` | `purchases.gross_weight` | `DECIMAL(10,3)` |
| `totalNetWeight` | `net_weight` | `net_weight` | `purchases.net_weight` | `DECIMAL(10,3)` |
| `subtotal` | `subtotal` | `subtotal` | `purchases.subtotal` | `DECIMAL(12,2)` |
| `makingChargesTotal` | `charges` | `charges` | `purchases.charges` | `DECIMAL(10,2)` |
| `discount` | `discount_amount` | `discount_amount` | `purchases.discount_amount` | `DECIMAL(10,2)` |
| `gstAmount` | `tax_amount` | `tax_amount` | `purchases.tax_amount` | `DECIMAL(10,2)` |
| `grandTotal` | `total_amount` | `total_amount` | `purchases.total_amount` | `DECIMAL(12,2)` |
| `paidAmount` | `paid_amount` | `paid_amount` | `purchases.paid_amount` | `DECIMAL(12,2)` |
| `balanceAmount` | `balance_amount` | `balance_amount` | `purchases.balance_amount` | `DECIMAL(12,2)` |
| `paymentStatus` | `payment_status` | `payment_status` | `purchases.payment_status` | `ENUM` |
| `notes` | `notes` | `notes` | `purchases.notes` | `TEXT` |

---

## 2. Purchase Line Item Field Mappings

| Flutter Item Property | API Request/Response JSON Field | Backend Service Field | MySQL Column | Data Type |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `id` | `id` | `purchase_items.id` | `INT UNSIGNED` |
| `purchaseId` | `purchase_id` | `purchase_id` | `purchase_items.purchase_id` | `INT UNSIGNED` |
| `itemName` | `item_name` | `item_name` | `purchase_items.item_name` | `VARCHAR(150)` |
| `metalType` | `metal_type` | `metal_type` | `purchase_items.metal_type` | `VARCHAR(50)` |
| `purity` | `purity` | `purity` | `purchase_items.purity` | `VARCHAR(20)` |
| `grossWeight` | `gross_weight` | `gross_weight` | `purchase_items.gross_weight` | `DECIMAL(10,3)` |
| `netWeight` | `net_weight` | `net_weight` | `purchase_items.net_weight` | `DECIMAL(10,3)` |
| `quantity` | `quantity` | `quantity` | `purchase_items.quantity` | `INT` |
| `ratePerGram` | `rate` | `rate` | `purchase_items.rate` | `DECIMAL(10,2)` |
| `makingCharges` | `charges` | `charges` | `purchase_items.charges` | `DECIMAL(10,2)` |
| `itemTotal` | `total_price` | `total_price` | `purchase_items.total_price` | `DECIMAL(12,2)` |
