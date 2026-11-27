# RAJESH JEWELLERY – SETTINGS API FIELD MAPPING SPECIFICATION

**Application**: Rajesh Gold & Pawn (Settings Feature Module)  
**Date**: 25 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  

---

## 1. Business & Tax Configuration Mappings (`GET / PUT /api/settings`)

| Flutter Settings Property | API Request/Response JSON Path | MySQL Column | Data Type |
| :--- | :--- | :--- | :--- |
| `businessName` | `business.business_name` | `settings_business.business_name` | `VARCHAR(100)` |
| `address` | `business.address` | `settings_business.address` | `TEXT` |
| `contactNumber` | `business.contact_number` | `settings_business.contact_number` | `VARCHAR(20)` |
| `email` | `business.email` | `settings_business.email` | `VARCHAR(100)` |
| `gstin` | `business.gstin` | `settings_business.gstin` | `VARCHAR(20)` |
| `currencyCode` | `business.currency_code` | `settings_business.currency_code` | `VARCHAR(10)` |
| `currencySymbol` | `business.currency_symbol` | `settings_business.currency_symbol` | `VARCHAR(5)` |
| `taxRate` | `tax.tax_rate` | `settings_tax.tax_rate` | `DECIMAL(5,2)` |
| `isTaxEnabled` | `tax.is_enabled` | `settings_tax.is_enabled` | `TINYINT(1)` |

---

## 2. Invoice Template Mappings (`GET / PUT /api/settings`)

| Flutter Invoice Property | API Request/Response JSON Path | MySQL Column | Data Type |
| :--- | :--- | :--- | :--- |
| `invoicePrefix` | `invoice.prefix` | `settings_invoice.prefix` | `VARCHAR(20)` |
| `invoiceSuffix` | `invoice.suffix` | `settings_invoice.suffix` | `VARCHAR(20)` |
| `startingNumber` | `invoice.starting_number` | `settings_invoice.starting_number` | `INT` |
| `invoiceTerms` | `invoice.terms_and_conditions` | `settings_invoice.terms_and_conditions` | `TEXT` |
| `invoiceFooter` | `invoice.footer_text` | `settings_invoice.footer_text` | `TEXT` |

---

## 3. Account & Security Mappings (`/api/settings/account`, `/password`, `/username`)

| Flutter Property | API JSON Field | Endpoint Method | MySQL Target Column |
| :--- | :--- | :--- | :--- |
| `fullName` | `full_name` | `PUT /api/settings/account` | `users.full_name` |
| `email` | `email` | `PUT /api/settings/account` | `users.email` |
| `phone` | `phone` | `PUT /api/settings/account` | `users.phone` |
| `currentPassword` / `newPassword` | `currentPassword`, `newPassword` | `PUT /api/settings/password` | `users.password_hash` (Bcrypt) |
| `newUsername` | `newUsername`, `password` | `PUT /api/settings/username` | `users.username` |
