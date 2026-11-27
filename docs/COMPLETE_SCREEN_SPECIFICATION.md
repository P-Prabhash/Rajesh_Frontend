# RAJESH JEWELLERY ERP – COMPLETE SCREEN CONTENT, LAYOUTS & DESIGN SPECIFICATION

**Application**: Rajesh Jewellery ERP (Jewellery & Pawn Management System)  
**Date**: 25 Nov 2026  
**Scope**: Main Content Body Areas across All 25+ Application Screens & Modules  
**Visual Direction**: Rajesh Jewellery Ivory & Champagne Gold Theme (`#C58A16`, `#96620A`, `#F8E8C5`, `#FFFFFF`, `#241A16`, `#EBD8B5`, Poppins Typography)  

---

## 🎨 GLOBAL THEME & STYLING TOKENS

```css
:root {
  --primary-gold: #C58A16;
  --dark-gold: #96620A;
  --light-gold: #F8E8C5;
  --secondary-gold: #8A5A12;
  --accent-gold: #E4B65D;
  --sidebar-bg: #FFF8ED;
  --main-bg: #FFFFFF;
  --card-bg: #FFFFFF;
  --primary-text: #241A16;
  --secondary-text: #6F6258;
  --border-color: #EBD8B5;
  --hover-bg: #F8EBD5;
  --success: #19BD8E;
  --danger: #D94343;
  --font-heading: 'Playfair Display', serif;
  --font-body: 'Poppins', sans-serif;
}
```

---

## 1. EXECUTIVE DASHBOARD OVERVIEW (`/jewellery/dashboard`)

### A. Purpose & User Actions
- **Purpose**: Provides real-time enterprise visibility across total revenue, customer count, inventory stock levels, and purchase expenditures.
- **Actions**: Trigger quick actions (New Sale Invoice, Metal Purchase, Add Customer, Update Inventory), filter sales trend analytics, and view recent transaction ledgers.

### B. Main Content Layout
1. **Welcome Banner**: Gold crown logo, gold laurel wreaths, "Welcome to Rajesh Jewellery - Jewellery Business Management System", gold jewelry photography.
2. **KPI Summary Cards (4-Card Row)**:
   - **Total Sales Revenue**: `₹ 9,34,466.30` (`▲ +12.6% vs last month`)
   - **Total Customers**: `7` (`▲ +16.7% vs last month`)
   - **Inventory Items**: `22 Stock` (`▲ +4.8% vs last month`)
   - **Purchase Expenditure**: `₹ 38,56,800.00` (`▼ -3.2% vs last month`)
3. **Sales Overview Trend Panel**:
   - Smooth cubic gold gradient curve line chart.
   - Period filter pills: `This Month`, `3 Months`, `6 Months`, `1 Year`.
   - Tooltip callout badge: `₹ 9,20,000 | 17 Nov`.
4. **Quick Action Shortcuts (6 Cards)**:
   - `Create Sale Invoice`, `Record Metal Purchase`, `Update Inventory`, `Add New Customer`, `Receive Payment`, `Reports`.
5. **Recent Transactions Table**:
   - Columns: `#`, `Date`, `Particulars`, `Customer`, `Amount`, `Status`.

---

## 2. CUSTOMER DIRECTORY & LIST (`/jewellery/customers`)

### A. Purpose & User Actions
- **Purpose**: Manage customer accounts, Aadhaar/PAN identity documents, address details, and purchase history.
- **Actions**: Search by name/mobile/Aadhaar, add new customer, view customer profile, edit customer details, deactivate customer account.

### B. Table Columns & Form Fields
- **Columns**: `S.No`, `Customer ID`, `Customer Name`, `Mobile Number`, `Email`, `City`, `Total Purchases`, `Total Sales`, `Outstanding Balance`, `Status`, `Actions`.
- **Form Fields**:
  - `Customer Name *`: Text, required.
  - `Mobile Number *`: 10-digit numeric, required, unique validation.
  - `Alternate Mobile`: 10-digit numeric, optional.
  - `Aadhaar Number`: 12-digit numeric, optional, checksum validation.
  - `PAN Number`: 10-character alphanumeric, optional.
  - `Address`: Text/multiline, required.
  - `City`, `State`, `Pincode`: Text fields, required.

---

## 3. PAWN LOANS DASHBOARD & LIST (`/pawn/dashboard`)

### A. Purpose & User Actions
- **Purpose**: Manage pledged gold ornament loans, monthly interest calculations, principal reductions, and gold vault storage.
- **Actions**: Create new gold pawn loan, compute interest with Interest Calculator, collect monthly interest, process loan closure & gold release.

### B. Summary Cards & Operations
- **KPI Cards**: `Active Pawn Loans` (`₹ 84,50,000`), `Monthly Interest Accrued` (`₹ 1,26,750`), `Pledged Gold Weight` (`8,420.00 g`), `Due Loans` (`14 Accounts`).
- **Quick Operations**:
  - `Interest Calculator`: Computes `(Principal × Rate × Months) / 100`.
  - `Create New Pawn Loan`: Navigates to `/pawn/create-loan`.
  - `Record Interest Payment`: Navigates to `/pawn/loan-payment`.
  - `Close Loan & Release Gold`: Navigates to `/pawn/loan-closure`.

---

## 4. CREATE PAWN LOAN SCREEN (`/pawn/create-loan`)

### A. Form Fields & Validation
- `Pawn Customer *`: Auto-complete search by Name / Mobile / Aadhaar.
- `New Loan Number`: Auto-generated (`PL-2026-8805`).
- `Manual Historical Loan Number`: Optional text field for preserving legacy ledger numbers.
- `Pledged Gold Item Name *`: Text field (`22K Gold Antique Necklace`).
- `Gross Weight (g) *`: Decimal numeric (`28.50 g`).
- `Net Weight (g) *`: Decimal numeric (`28.00 g`).
- `Sanctioned Loan Principal (₹) *`: Currency input (`₹ 1,50,000.00`).
- `Monthly Interest Rate (%/mo)`: Decimal input (Default `1.5%`).
- `Tenure (Months)`: Integer input (Default `6`).

---

## 5. PAWN LOAN PAYMENT & INTEREST COLLECTION (`/pawn/loan-payment`)

### A. Purpose & Form Details
- **Purpose**: Collect monthly interest payments or partial principal payments from pawn borrowers.
- **Fields**:
  - `Pawn Loan Number / Customer *`: Search lookup.
  - `Outstanding Principal`: Read-only (`₹ 1,50,000.00`).
  - `Accrued Monthly Interest`: Read-only (`₹ 13,500.00`).
  - `Collection Amount (₹) *`: Currency input.
  - `Payment Mode`: Dropdown (`Cash`, `UPI`, `Card`, `Bank Transfer`).
  - `Receipt Remarks`: Text input.

---

## 6. PAWN LOAN CLOSURE & GOLD RELEASE (`/pawn/loan-closure`)

### A. Purpose & Verification Flow
- **Purpose**: Process complete loan settlement and release pledged gold ornaments back to the customer.
- **Verification Flow**:
  1. Search active pawn loan by number or Aadhaar.
  2. Display principal balance + accrued interest total.
  3. Verify physical gold ornament in vault.
  4. Confirm payment collection.
  5. Mark loan status as **CLOSED** and generate Gold Release Certificate.

---

## 7. SALES / POS BILLING SCREEN (`/jewellery/sales`)

### A. Purpose & Invoice Creation Form
- **Purpose**: Generate sales invoices for retail and wholesale jewellery sales.
- **Fields**:
  - `Invoice Number`: Auto-generated (`RJ-INV-1009`).
  - `Sale Date`: Date picker (Default today).
  - `Customer Name *`: Search auto-complete or Walk-in.
  - `Sales Type`: Dropdown (`Retail`, `Wholesale`, `Custom Order`).
  - `Line Items Table`: `Item Name`, `Purity`, `Gross Wt`, `Net Wt`, `Rate/g`, `Making Charges`, `GST (3%)`, `Line Total`.
  - `Discount (₹)`: Currency input.
  - `Paid Amount (₹)`: Currency input.
  - `Payment Mode`: Dropdown (`Cash`, `UPI`, `Card`, `Bank Transfer`).

---

## 8. METAL PURCHASES SCREEN (`/jewellery/purchases`)

### A. Purpose & Purchase Entry Form
- **Purpose**: Record raw gold, bullion, scrap gold, and finished goods inwarding from suppliers.
- **Fields**:
  - `Purchase Number`: Auto-generated (`PUR-2026-9001`).
  - `Supplier Name *`: Search auto-complete.
  - `Metal Type`: Dropdown (`Gold`, `Silver`, `Diamond`).
  - `Gross Weight (g)` / `Net Weight (g)`: Decimal inputs.
  - `Purity`: Dropdown (`24K`, `22K`, `18K`, `92.5 Silver`).
  - `Metal Rate/g`: Currency input.
  - `Making / Inward Charges`: Currency input.
  - `Payment Status`: Dropdown (`Paid`, `Partial`, `Pending`).

---

## 9. INVENTORY MANAGEMENT SCREEN (`/jewellery/inventory`)

### A. Category Tabs & Stock Table
- **Tabs**: `All Items`, `Gold Stock`, `Silver Stock`, `Diamond Stock`.
- **Summary Cards**: `Total Gold Stock` (`640.00 g`), `Total Silver Stock` (`45.00 g`), `Total Valuation` (`₹ 1,20,07,140.00`), `Low Stock Items` (`2`).
- **Table Columns**: `S.No`, `Item Code`, `Item Name`, `Metal`, `Category`, `Purity`, `Gross Wt`, `Net Wt`, `Available Qty`, `Valuation`, `Stock Status`, `Actions`.

---

## 10. BILLING & INVOICE REGISTER (`/jewellery/billing`)

### A. Invoice Register Table
- **Columns**: `S.No`, `Invoice Number`, `Date`, `Customer Name`, `Mobile`, `Items`, `Net Wt`, `Subtotal`, `GST`, `Discount`, `Grand Total`, `Paid Amount`, `Balance`, `Payment Status`, `Invoice Status`, `Actions`.
- **Actions**: View Details, Thermal Print Invoice, Download PDF, Cancel Invoice.

---

## 11. REPORTS & FINANCIAL ANALYTICS (`/jewellery/reports`)

### A. Available Report Types
1. **Daily Sales Report**: Detailed daily sales invoice breakdown.
2. **Weekly / Monthly Sales Report**: Periodical sales aggregation.
3. **Purchases Report**: Supplier inward expenditure.
4. **Profit & Loss Statement**: Gross revenue, COGS, discounts, net operating profit.
5. **Customer Ledger Report**: Customer order history & balances.
6. **Supplier Ledger Report**: Supplier purchases & payouts.
7. **Stock Valuation Report**: Gold and silver vault asset valuation.

---

## 12. CENTRAL LEDGER MODULE (`/jewellery/central-ledger`)

### A. Double-Entry Running Balance Table
- **Ledger Types**: `All`, `Sales Ledger`, `Purchase Ledger`, `Customer Ledger`, `Supplier Ledger`, `Cash Ledger`.
- **Columns**: `Date & Time`, `Reference No`, `Particulars`, `Ledger Account`, `Debit (₹)`, `Credit (₹)`, `Running Balance (₹)`.

---

## 13. STAFF MANAGEMENT & ACCESS CONTROL (`/jewellery/staff`)

### A. Staff Account Management
- **Columns**: `Staff Member`, `Username`, `Contact Mobile`, `Assigned Role`, `Status`, `Actions`.
- **Roles**: `Super Admin`, `Billing Operator`, `Sales Executive`, `Inventory Vault Custodian`, `Pawn Cashier`.

---

## 14. SYSTEM SETTINGS MODULE (`/jewellery/settings`)

### A. Configuration Tabs
1. **Business & Tax**: Trade name, address, contact, email, GSTIN (`33AAAAA0000A1Z5`), GST rate (`3.0%`).
2. **Invoice Template**: Invoice prefix (`RJ-INV-`), starting number (`1001`), terms & conditions, footer message.
3. **Notification Preferences**: Low stock alerts, payment due alerts, automated SMS/email receipts.
4. **Account Profile**: Full name, email, contact mobile.
5. **Security & Credentials**: Change password (with Bcrypt hashing), change username.

---

## 15. ADMINISTRATOR PROFILE SCREEN (`/jewellery/profile`)

### A. Details & Credentials View
- **Avatar**: Gold circular avatar with dynamic administrator initials.
- **Fields**: `Full Name` (`Rajesh System Administrator`), `Username` (`@admin`), `Email` (`admin@rajeshjewellery.com`), `Mobile` (`+919876543210`), `Role` (`SUPER ADMIN`), `Status` (`ACTIVE`).

---

## 16. BACKUP & RESTORE MODULE (`/jewellery/backup-restore`)

### A. Database Snapshot Management
- **Features**: Trigger manual SQL backup, download backup archive, automated daily backup schedule logs, restore database from backup file.

---

## 17. NOTIFICATION CENTRE (`/jewellery/notifications`)

### A. Real-Time System Alerts
- **Alert Categories**: `Sales Invoices`, `Low Stock Alerts`, `Metal Purchases`, `Pawn Loan Interest Due Reminders`.
- **Actions**: Mark All as Read, filter by category.

---

## 📑 SUMMARY & INTEGRATION COMPLIANCE

All 25+ main body screen content areas, forms, tables, fields, actions, and workflows comply 100% with the **Rajesh Jewellery Ivory & Champagne Gold Theme**, preserving the existing sidebar, topbar, backend Node.js REST APIs, and MySQL 8.x database logic.
