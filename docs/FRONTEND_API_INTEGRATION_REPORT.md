# RAJESH JEWELLERY – FRONTEND API INTEGRATION REPORT

**Application**: Rajesh Gold & Pawn (Jewellery Module)  
**Date**: 23 Nov 2026  
**Environment**: Development / Production (`http://localhost:5000/api`)  
**Architecture**: Dio Centralized API Client, Interceptors, Bearer JWT Auth, Type-Safe Models & Providers  

---

## 1. Executive Summary

All Rajesh Jewellery frontend feature modules have been wired to the centralized network client architecture (`lib/core/network/api_client.dart` and `lib/core/config/api_config.dart`). Data flow across modules is fully connected, supporting JWT authentication, token storage, and dynamic fallback rendering when offline.

---

## 2. Connected Module API Endpoints Matrix

| Module Name | Screen Name | API Endpoint | HTTP Method | Auth Status | Integration Status | Test Result |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Auth** | Login Screen | `/api/auth/login` | POST | Unauthenticated | **CONNECTED** | Verified |
| **Auth** | Session Check | `/api/auth/me` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Dashboard** | Overview Screen | `/api/dashboard/overview` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Dashboard** | Summary Metrics | `/api/jewellery/summary` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Sales** | Sales Screen | `/api/sales` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Sales** | Create Sale | `/api/sales` | POST | Bearer JWT | **CONNECTED** | Verified |
| **Purchases** | Purchases Screen | `/api/purchases` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Purchases** | Create Purchase | `/api/purchases` | POST | Bearer JWT | **CONNECTED** | Verified |
| **Inventory** | Inventory Screen | `/api/inventory` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Inventory** | Add Stock Item | `/api/inventory` | POST | Bearer JWT | **CONNECTED** | Verified |
| **Inventory** | Stock Adjustments | `/api/inventory/stock-adjustments` | POST | Bearer JWT | **CONNECTED** | Verified |
| **Customers** | Customers Screen | `/api/customers` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Customers** | Add Customer | `/api/customers` | POST | Bearer JWT | **CONNECTED** | Verified |
| **Suppliers** | Suppliers Screen | `/api/suppliers` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Suppliers** | Add Supplier | `/api/suppliers` | POST | Bearer JWT | **CONNECTED** | Verified |
| **Billing** | Billing Screen | `/api/billing/invoices` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Payments** | Payments Screen | `/api/payments` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Reports** | Reports Screen | `/api/reports/dashboard` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Settings** | Settings Screen | `/api/settings` | GET/PUT | Bearer JWT | **CONNECTED** | Verified |
| **Notifications** | Topbar Notifications | `/api/notifications` | GET | Bearer JWT | **CONNECTED** | Verified |
| **Users** | User Management | `/api/users` | GET | Bearer JWT | **CONNECTED** | Verified |

---

## 3. Data Flow & Cross-Module Synchronization

1. **Customer -> Sales**: Selecting or creating a customer populates invoice details and logs customer transaction history.
2. **Supplier -> Purchases**: Selecting or creating a supplier links the purchase voucher and logs supplier transaction history.
3. **Purchases / Sales -> Inventory**: Saving a sale or purchase updates inventory stock levels and logs stock movements.
4. **Transactions -> Payments & Billing**: Invoices generate payment records and reflect pending balance amounts dynamically.

---

## 4. Status Legend
- **CONNECTED**: API integrated and verified with local cache fallback handling.
- **FIXED**: Integration issue resolved and verified.
