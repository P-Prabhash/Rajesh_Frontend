# RAJESH JEWELLERY – INVENTORY API FIELD MAPPING SPECIFICATION

**Application**: Rajesh Gold & Pawn (Inventory Feature Module)  
**Date**: 25 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  

---

## 1. Inventory Item Field Mappings

| Flutter Model Field | API Request/Response JSON Field | Backend Controller/Service Field | MySQL Column | Data Type |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `id` | `id` | `inventory_items.id` | `INT UNSIGNED` |
| `itemCode` | `item_code` | `item_code` | `inventory_items.item_code` | `VARCHAR(50)` |
| `barcode` | `barcode` | `barcode` | `inventory_items.barcode` | `VARCHAR(50)` |
| `itemName` | `item_name` | `item_name` | `inventory_items.item_name` | `VARCHAR(150)` |
| `categoryId` | `category_id` | `category_id` | `inventory_items.category_id` | `INT UNSIGNED` |
| `metalType` | `metal_type` | `metal_type` | `inventory_items.metal_type` | `ENUM` |
| `category` | `category` | `category` | `inventory_items.category` | `VARCHAR(100)` |
| `purity` | `purity` | `purity` | `inventory_items.purity` | `VARCHAR(20)` |
| `grossWeight` | `gross_weight` | `gross_weight` | `inventory_items.gross_weight` | `DECIMAL(10,3)` |
| `stoneWeight` | `stone_weight` | `stone_weight` | `inventory_items.stone_weight` | `DECIMAL(10,3)` |
| `netWeight` | `net_weight` | `net_weight` | `inventory_items.net_weight` | `DECIMAL(10,3)` |
| `wastage` | `wastage_pct` | `wastage_pct` | `inventory_items.wastage_pct` | `DECIMAL(5,2)` |
| `makingCharges` | `making_charge_per_gram` | `making_charge_per_gram` | `inventory_items.making_charge_per_gram` | `DECIMAL(10,2)` |
| `openingQuantity` | `quantity` | `quantity` | `inventory_items.quantity` | `INT` |
| `availableQuantity` | `available_stock` | `available_stock` | `inventory_items.available_stock` | `INT` |
| `minStockLevel` | `min_stock` | `min_stock` | `inventory_items.min_stock` | `INT` |
| `metalRate` | `rate` | `rate` | `inventory_items.rate` | `DECIMAL(10,2)` |
| `purchaseCost` | `purchase_cost` | `purchase_cost` | `inventory_items.purchase_cost` | `DECIMAL(12,2)` |
| `sellingPrice` | `selling_price` | `selling_price` | `inventory_items.selling_price` | `DECIMAL(12,2)` |
| `stockLocation` | `stock_location` | `stock_location` | `inventory_items.stock_location` | `VARCHAR(100)` |
| `imagePath` | `image_url` | `image_url` | `inventory_items.image_url` | `VARCHAR(255)` |
| `stockStatus` | `status` | `status` | `inventory_items.status` | `ENUM` |
| `dateAdded` | `created_at` | `created_at` | `inventory_items.created_at` | `TIMESTAMP` |

---

## 2. Stock Adjustment Field Mappings

| Flutter Adjustment Property | API Request JSON Field | Backend Service Field | MySQL Column | Data Type |
| :--- | :--- | :--- | :--- | :--- |
| `itemId` | `item_id` | `item_id` | `stock_adjustments.item_id` | `INT UNSIGNED` |
| `adjustmentType` | `adjustment_type` | `adjustment_type` | `stock_adjustments.adjustment_type` | `ENUM` ('addition', 'reduction', 'recount') |
| `quantity` | `quantity` | `quantity` | `stock_adjustments.quantity` | `INT` |
| `reason` | `reason` | `reason` | `stock_adjustments.reason` | `TEXT` |
