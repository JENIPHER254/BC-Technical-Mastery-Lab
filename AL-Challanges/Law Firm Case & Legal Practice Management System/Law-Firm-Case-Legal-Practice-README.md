# LexBridge Legal Associates — Legal Practice Management System

**Business Central AL Extension | Advanced Development Challenge**

[![Business Central](https://img.shields.io/badge/Business%20Central-AL-blue)](https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-programming-in-al)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## Table of Contents

1. [Overview](#overview)
2. [Business Scenario](#business-scenario)
3. [Object Inventory](#object-inventory)
4. [Architecture](#architecture)
5. [Prerequisites](#prerequisites)
6. [Installation](#installation)
7. [Configuration](#configuration)
8. [Usage Guide](#usage-guide)
9. [Business Rules & Validation](#business-rules--validation)
10. [Codeunit Procedures](#codeunit-procedures)
11. [Triggers Reference](#triggers-reference)
12. [Expert-Level Features](#expert-level-features)
13. [Development Roadmap](#development-roadmap)
14. [Testing](#testing)
15. [Assessment Criteria](#assessment-criteria)
16. [Project Structure](#project-structure)
17. [Contributing](#contributing)
18. [License](#license)

---

## Overview

This AL extension provides a complete **Legal Practice Management System** for **LexBridge Legal Associates**, a fictional law firm handling civil litigation, criminal defence, corporate law, property disputes, employment matters, family law, and commercial contracts.

The module coordinates multiple tables and uses triggers to automatically populate information, enforce business rules, and prevent invalid operations — all while maintaining data integrity at the table level (not just in page triggers).

**Key capabilities:**

- Automated client & case number generation (No. Series)
- Advocate assignment with workload and certificate validation
- Legal fee calculation from service definitions
- Court hearing scheduling with next-hearing tracking
- Case expense approval workflow
- Invoice generation with configurable VAT
- Payment registration with overpayment prevention
- Case closure enforcement (financial & legal obligations)
- Full audit trail via Case History
- Role-based security and confidential data protection

---

## Business Scenario

When a client approaches the firm, an advocate opens a **client matter (case)**. The system automatically:

| Process | Automation |
|---------|-----------|
| Client onboarding | Unique client number, validated contact details |
| Case registration | Unique case reference, creation metadata, status |
| Advocate assignment | Department match, certificate check, workload check |
| Fee calculation | Service-based fee suggestion |
| Hearing management | Schedule tracking, next-hearing propagation |
| Expense tracking | Approval workflow, threshold rules |
| Billing | Invoice generation, VAT calculation |
| Payments | Balance updates across invoice → case → client |
| Closure | Multi-condition validation before closing |

---

## Object Inventory

### Tables

| Object | ID | Name | Purpose |
|--------|-----|------|---------|
| Table | 50200 | Legal Client | Law firm clients |
| Table | 50201 | Legal Advocate | Firm advocates & workload |
| Table | 50202 | Legal Case | **Main table** — case lifecycle |
| Table | 50203 | Legal Service | Service catalogue & pricing |
| Table | 50204 | Court Hearing | Hearing schedules |
| Table | 50205 | Case Expense | Case-related expenses |
| Table | 50206 | Legal Invoice | Client invoices |
| Table | 50207 | Legal Payment | Payment records |
| Table | 50208 | Case History | Audit trail |

### Pages

| Object | ID | Name |
|--------|-----|------|
| Page | 50200 | Legal Clients |
| Page | 50201 | Legal Client Card |
| Page | 50202 | Legal Advocates |
| Page | 50203 | Legal Cases |
| Page | 50204 | Legal Case Card |
| Page | 50205 | Legal Services |
| Page | 50206 | Court Hearings |
| Page | 50207 | Case Expenses |
| Page | 50208 | Legal Invoices |
| Page | 50209 | Legal Payments |

### Codeunit

| Object | ID | Name |
|--------|-----|------|
| Codeunit | 50200 | Legal Case Management |

### Enums (required)

- `Client Type` — Individual, Company, Government, Partnership
- `Client Status` — Active, Inactive, Suspended
- `Department` — Litigation, Corporate, Property, Employment, Family, Criminal
- `Billing Method` — Fixed Fee, Hourly, Retainer, Contingency
- `Case Status` — Open, Under Review, Active, Pending Court, Awaiting Client, On Hold, Won, Lost, Withdrawn, Closed
- `Case Category` — Civil, Criminal, Corporate, Property, Employment, Family, Commercial
- `Case Outcome` — Won, Lost, Settled, Withdrawn, Dismissed, N/A
- `Hearing Type` — Mention, Hearing, Trial, Judgment, Ruling
- `Hearing Status` — Scheduled, Completed, Adjourned, Cancelled
- `Expense Type` — Court Filing, Transport, Certification, Process Server, Research, Other
- `Approval Status` — Pending, Approved, Rejected
- `Invoice Status` — Draft, Issued, Partially Paid, Paid, Overdue, Cancelled
- `Payment Method` — Bank Transfer, M-Pesa, Cheque, Cash
- `Payment Status` — Pending, Posted, Reversed

---

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        PAGES (UI Layer)                     │
│  Legal Case Card · Client Card · Advocate List · FactBoxes  │
└──────────────────────────┬──────────────────────────────────┘
                           │ Actions → Codeunit
┌──────────────────────────▼──────────────────────────────────┐
│           CODEUNIT 50200 "Legal Case Management"            │
│  GenerateCaseNumber · PopulateClientDetails · AssignAdvocate│
│  PopulateServiceDetails · CreateInvoice · RegisterPayment   │
│  ScheduleHearing · CloseCase                                │
└──────────────────────────┬──────────────────────────────────┘
                           │ Validates & mutates
┌──────────────────────────▼──────────────────────────────────┐
│                    TABLES (Data Layer)                      │
│  Legal Client · Legal Advocate · Legal Case · Legal Service │
│  Court Hearing · Case Expense · Legal Invoice · Legal Payment│
│  Case History                                               │
│  ── OnInsert / OnModify / OnDelete / OnValidate ──          │
└─────────────────────────────────────────────────────────────┘
```

**Design principle:** Business logic lives in **table triggers and the codeunit**, never solely in page triggers. This guarantees data integrity whether records are modified via pages, APIs, or other AL objects.

---

## Prerequisites

- **Microsoft Dynamics 365 Business Central** (v22 or later recommended)
- **AL Language extension** for Visual Studio Code
- **Business Central AL Development** environment (sandbox or Docker)
- Basic familiarity with AL: tables, pages, codeunits, triggers, No. Series

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/lexbridge/legal-case-management.git
cd legal-case-management
```

### 2. Open in VS Code

```bash
code .
```

### 3. Configure `launch.json`

Point to your Business Central sandbox:

```json
{
  "version": "0.3.0",
  "configurations": [
    {
      "name": "Your BC Sandbox",
      "type": "al",
      "request": "launch",
      "environmentType": "Sandbox",
      "environmentName": "BC-SANDBOX",
      "tenant": "default",
      "breakOnError": true,
      "launchBrowser": true,
      "enableLongRunningSqlStatements": true,
      "enableSqlInformationDebugger": true
    }
  ]
}
```

### 4. Download symbols

`Ctrl+Shift+P` → **AL: Download Symbols**

### 5. Publish

`F5` to publish and launch, or:

```bash
al publish --environment BC-SANDBOX
```

### 6. Verify installation

In Business Central, search for **Legal Clients**, **Legal Advocates**, or **Legal Cases**.

---

## Configuration

### No. Series Setup

Create the following No. Series in **No. Series** page:

| No. Series Code | Description | Format |
|-----------------|-------------|--------|
| `LEGCLI` | Legal Client Nos. | `CL-00001` |
| `LEGADV` | Legal Advocate Nos. | `ADV-0001` |
| `LEGCASE` | Legal Case Nos. | `LEX-2026-00001` |
| `LEGSVC` | Legal Service Codes | `SVC-001` |
| `LEGHEAR` | Hearing Nos. | `HRG-00001` |
| `LEGEXP` | Expense Nos. | `EXP-00001` |
| `LEGINV` | Invoice Nos. | `INV-2026-00001` |
| `LEGPAY` | Payment Nos. | `PAY-00001` |

> **Important:** Case numbers follow `LEX-YYYY-NNNNN` using a **No. Series with a year segment**. Configure the No. Series line accordingly.

### VAT Configuration

VAT is **not hardcoded**. Configure the tax percentage in:

**Legal Setup** (Table 50209 — additional setup table) or use Business Central's **General Posting Setup** / **VAT Posting Setup**.

Default recommendation: a `Legal Setup` singleton table with fields:

| Field | Type | Default |
|-------|------|---------|
| VAT % | Decimal | 16.00 |
| Partner Approval Threshold | Decimal | 50,000 |
| Currency Code | Code[10] | KES |

> **Do not hardcode VAT (e.g., `16.0`).** Read it from configuration so the firm can change rates without code deployment.

### Permission Sets

Create permission sets for:

| Role | Access |
|------|--------|
| `LEGAL-CLERK` | Clients, Cases (read/write), Hearings, Expenses (submit) |
| `LEGAL-ADVOCATE` | Cases (assigned only), Hearings, Expenses, Invoice (read) |
| `LEGAL-PARTNER` | Full access including expense approval, case closure |
| `LEGAL-FINANCE` | Invoices, Payments, financial totals (read/write) |

> **Confidentiality:** Client details and case records are confidential. Apply **security filters** on the Legal Case page so advocates only see assigned cases.

---

## Usage Guide

### 1. Create a Legal Client

1. Search **Legal Clients** → **New**
2. Client No. auto-generates from `LEGCLI`
3. Select **Client Type** (Individual, Company, Government, Partnership)
4. Enter **Client Name**, **ID/Registration No.** (must be unique), **Phone**, **Email**
5. Phone and email are **validated on entry**
6. Save → **Client Status** defaults to Active

### 2. Create a Legal Advocate

1. Search **Legal Advocates** → **New**
2. Enter **Full Name**, **Department**, **Practising Certificate No.**
3. Set **Active** and **Maximum Active Cases**
4. Current Active Cases starts at 0 and updates automatically

### 3. Create a Legal Case (Main Workflow)

1. Search **Legal Cases** → **New**
2. **Case No.** auto-generates on insert (`LEX-YYYY-NNNNN`)
3. Select **Client No.** → Client Name, Phone, Email populate; client active status validated
4. Enter **Case Title**, **Case Category**, **Court Name**, **Court Location**, **Filing Date**
5. Select **Advocate No.** → Advocate Name and Department populate; certificate, active status, department match and workload validated
6. Select **Service Code** → Service Description, Department, Billing Method populate; fee suggested
7. Confirm **Agreed Fee**
8. **Created By** and **Created Date** auto-populate; **Case Status** defaults to Open

### 4. Schedule a Hearing

1. From Legal Case Card → **Schedule Hearing** action
2. System validates: case exists, hearing date valid, no duplicate (case + court + date + time)
3. Hearing inserts; **Next Hearing Date** on the case updates to the earliest upcoming hearing

### 5. Record an Expense

1. Search **Case Expenses** → **New**
2. Select **Case No.**, enter **Expense Type**, **Description**, **Amount**
3. Amount must be ≥ 0
4. Amount > **KES 50,000** → requires **Partner Approval**
5. Only **Approved** expenses roll into the case's **Case Expenses** total

### 6. Create an Invoice

1. From Legal Case Card → **Create Invoice** action
2. Codeunit retrieves case, verifies it is active, calculates professional fees from service/billing method, pulls approved expenses, calculates VAT from config
3. Invoice generates with unique number
4. Case **Total Invoiced** and **Outstanding Amount** update

### 7. Register a Payment

1. Search **Legal Payments** → **New**
2. Select **Invoice No.** → Case No., Client No., outstanding balance populate
3. Enter **Payment Method**, **Reference No.**, **Amount**
4. Payment cannot exceed invoice balance (overpayment blocked)
5. On posting: invoice balance, invoice status, case Total Paid, client Outstanding Balance all update

### 8. Close a Case

1. From Legal Case Card → **Close Case** action
2. System **blocks closure** if any of the following exist:
   - Unpaid invoices
   - Pending expenses awaiting approval
   - Future scheduled hearings
   - Missing outcome where required
3. On success: Status → Closed, Closure Date set, advocate's Current Active Cases decremented, Case History entry created

---

## Business Rules & Validation

### Legal Client

| Rule | Enforcement |
|------|-------------|
| Client No. auto-generated | `OnInsert` via No. Series |
| ID/Registration No. unique | `OnValidate` — `FindFirst` check |
| Phone validated | `OnValidate` — format check |
| Email validated | `OnValidate` — format check |
| Inactive client cannot open case | Codeunit `PopulateClientDetails` |
| Total Cases auto-updates | Codeunit on case creation |
| Outstanding Balance reflects unpaid invoices | Codeunit on payment/invoice |

### Legal Advocate

| Rule | Enforcement |
|------|-------------|
| Active practising certificate required | Codeunit `AssignAdvocate` |
| Inactive advocate cannot receive cases | Codeunit `AssignAdvocate` |
| Max active case limit enforced | Codeunit `AssignAdvocate` (with `LockTable`) |
| Current Active Cases auto-updates | Codeunit on assign/close |

### Legal Case

| Rule | Enforcement |
|------|-------------|
| Case No. auto-generated | `OnInsert` via No. Series |
| Client details auto-populate | `OnValidate(Client No.)` |
| Advocate details auto-populate | `OnValidate(Advocate No.)` |
| Service details auto-populate | `OnValidate(Service Code)` |
| Agreed Fee validated | `OnValidate(Agreed Fee)` |
| Valid status transitions only | `OnValidate(Case Status)` |
| Cannot delete with financial transactions | `OnDelete` |
| Status changes audited | `OnModify` → Case History |

### Court Hearing

| Rule | Enforcement |
|------|-------------|
| Case details populate on Case No. | `OnValidate(Case No.)` |
| Completed hearing allows outcome + next date | `OnValidate(Hearing Status)` |
| Case Next Hearing Date = **next scheduled**, not most recent completed | Codeunit `ScheduleHearing` / hearing completion |

### Case Expense

| Rule | Enforcement |
|------|-------------|
| No negative amounts | `OnValidate(Amount)` |
| > KES 50,000 requires partner approval | `OnValidate(Amount)` |
| Only approved contribute to Case Expenses | Codeunit / rollup |
| Closed case expenses need authorization | `OnInsert` / codeunit |

### Legal Invoice

| Rule | Enforcement |
|------|-------------|
| Client details populate on Case No. | `OnValidate(Case No.)` |
| Total = Professional Fee + Expenses + VAT | `OnValidate` / calc fields |
| VAT from config, not hardcoded | Read from Legal Setup |
| No duplicate invoice per billing period (periodic methods) | Codeunit `CreateInvoice` |

### Legal Payment

| Rule | Enforcement |
|------|-------------|
| Invoice details populate on Invoice No. | `OnValidate(Invoice No.)` |
| No overpayment | `OnValidate(Amount)` |
| Invoice status auto-updates | Codeunit `RegisterPayment` |
| Case Total Paid updates | Codeunit `RegisterPayment` |
| Client Outstanding Balance updates | Codeunit `RegisterPayment` |

### Case History

| Rule | Enforcement |
|------|-------------|
| Every status change creates a record | `OnModify` on Legal Case |
| Users cannot edit or delete entries | `OnModify` / `OnDelete` blocked |

---

## Codeunit Procedures

**Codeunit 50200 "Legal Case Management"**

### `GenerateCaseNumber(var LegalCase: Record "Legal Case")`

Generates a unique case number using **No. Series** (`LEGCASE`). Format: `LEX-YYYY-NNNNN`.

```al
procedure GenerateCaseNumber(var LegalCase: Record "Legal Case")
var
    NoSeriesMgt: Codeunit "No. Series";
begin
    LegalCase."Case No." := NoSeriesMgt.GetNextNo('LEGCASE', LegalCase."Created Date", true);
end;
```

> **Challenge point:** Understand `NoSeriesMgt.GetNextNo` vs. manual incrementing. No. Series handles concurrency and gaps correctly.

### `PopulateClientDetails(var LegalCase: Record "Legal Case")`

- Retrieves client via `Record.Get()`
- Verifies client is **Active**
- Populates Name, Phone, Email
- Returns meaningful error if client missing or inactive

### `AssignAdvocate(var LegalCase: Record "Legal Case"; AdvocateNo: Code[20])`

- Retrieves advocate
- Verifies **Active** + **practising certificate valid**
- Checks **department compatibility**
- Checks **workload** (`Current Active Cases < Maximum Active Cases`)
- Uses **`LockTable()`** for concurrency safety
- Assigns advocate, populates details
- Increments `Current Active Cases`

> **Concurrency challenge:** Two users assigning the same advocate simultaneously must not exceed the limit. Use `LockTable()` inside a transaction.

### `PopulateServiceDetails(var LegalCase: Record "Legal Case")`

- Retrieves service
- Verifies **Active**
- Populates Service Description, Department, Billing Method
- Suggests **Standard Fee** or **Hourly Rate**

### `CreateInvoice(CaseNo: Code[20])`

1. Retrieve case
2. Verify case is active
3. Retrieve service + billing details
4. Calculate professional fees
5. Retrieve **approved** expenses
6. Calculate VAT from **config**
7. Generate invoice number
8. Create invoice
9. Update case financial totals

> **Duplicate prevention:** For periodic billing methods (Hourly, Retainer), block duplicate invoices for the same billing period.

### `RegisterPayment(InvoiceNo: Code[20]; Amount: Decimal)`

1. Retrieve invoice
2. Verify invoice is **Issued** (or Partially Paid)
3. Validate payment amount
4. **Prevent overpayment**
5. Create payment record
6. Update invoice balance
7. Update invoice status
8. Recalculate case balances
9. Update client balances

> **Transaction integrity:** Simultaneous payments must not overpay. Use `LockTable()` and `Commit()` carefully.

### `ScheduleHearing(CaseNo: Code[20]; HearingDetails: Record "Court Hearing")`

- Confirm case exists
- Populate case details
- Validate hearing date
- Prevent duplicate (case + court + date + time)
- Insert hearing
- Update **Next Hearing Date** on case (earliest upcoming, not most recent completed)

### `CloseCase(CaseNo: Code[20])`

**Blocks closure if any exist:**

- Unpaid invoices
- Pending expenses awaiting approval
- Future scheduled hearings
- Missing outcome where required

**On success:**

- Set Case Status → Closed
- Populate Closure Date
- Decrement advocate's Current Active Cases
- Create Case History entry

> **Critical:** Do not simply change the status field. The procedure must enforce the entire business process.

---

## Triggers Reference

| Trigger | Object | Required functionality |
|---------|--------|----------------------|
| `OnInsert` | Legal Case | Generate case number and creation info |
| `OnModify` | Legal Case | Protect sensitive info; track status changes |
| `OnDelete` | Legal Case | Prevent deletion with financial transactions |
| `OnValidate(Client No.)` | Legal Case | Populate client details |
| `OnValidate(Advocate No.)` | Legal Case | Assign advocate and populate details |
| `OnValidate(Service Code)` | Legal Case | Populate service details |
| `OnValidate(Agreed Fee)` | Legal Case | Validate fee |
| `OnValidate(Case Status)` | Legal Case | Enforce valid status transitions |
| `OnValidate(Invoice No.)` | Legal Payment | Populate payment information |
| `OnValidate(Amount)` | Legal Payment | Validate payment amount |
| `OnOpenPage` | List pages | Apply relevant filters |
| `OnNewRecord` | Card pages | Initialize defaults |
| `OnAction` | Card pages | Execute codeunit procedures |

> **Key principle:** Table validation protects data integrity even when records are modified through another page, an API, or another AL object.

---

## Expert-Level Features

| Challenge | What it tests | Implementation hint |
|-----------|---------------|---------------------|
| Concurrent advocate assignment | `LockTable` and concurrency | `LockTable()` before workload check |
| Simultaneous payment registration | Transaction integrity | `LockTable()` + guarded `Commit()` |
| No. Series implementation | Standard BC functionality | `NoSeriesMgt.GetNextNo` |
| Role-based case access | Security filters & permission sets | `SecurityFiltering` + permission sets |
| Case history | Event-driven auditing | `OnModify` → insert Case History |
| Automated overdue invoices | Job Queue | Job Queue entry + `OnRun` codeunit |
| Automatic hearing reminders | Notifications + scheduled processing | Job Queue + notification |
| Document attachment | Document Attachment integration | `Rec."Document Attachment"` |
| Partner expense approval | Workflow concepts | Approval Status + permission gate |
| Case profitability report | Query, report, aggregation | Query object + report |

> **Legal-business consideration:** Client information and case records are confidential. Enforce access restrictions and maintain an audit trail. **Never** put confidential client details in unnecessary notifications or general system logs.

---

## Development Roadmap

### Phase 1: Data Modelling
Create the nine tables, enums, relationships, keys and field definitions. — **Starting point**

### Phase 2: Table Triggers
Implement `OnInsert`, `OnModify`, `OnDelete` and `OnValidate`.

### Phase 3: Codeunit
Implement client population, advocate assignment, case creation and case closure.

### Phase 4: Financial Management
Implement invoices, expenses, payments, VAT and balance calculations.

### Phase 5: Pages
Create list pages, card pages, FactBoxes and actions.

### Phase 6: Advanced Functionality
Implement concurrency, security, auditing and Job Queues.

### Phase 7: Testing
Test edge cases, invalid operations, duplicate records and multiple-user scenarios.

---

## Testing

### Edge cases to test

| Scenario | Expected result |
|----------|-----------------|
| Create client with duplicate ID | Validation error |
| Open case for inactive client | Blocked with error |
| Assign inactive advocate | Blocked with error |
| Assign advocate at max capacity | Blocked with error |
| Two users assign same advocate concurrently | Only one succeeds; limit not exceeded |
| Negative expense amount | Validation error |
| Expense > KES 50,000 without approval | Requires partner approval |
| Add expense to closed case | Blocked without authorization |
| Payment exceeds invoice balance | Blocked |
| Two simultaneous payments on same invoice | No overpayment; transaction integrity |
| Duplicate hearing (same case/court/date/time) | Blocked |
| Close case with unpaid invoice | Blocked |
| Close case with future hearing | Blocked |
| Close case with pending expense | Blocked |
| Close case without outcome | Blocked |
| Edit/delete Case History entry | Blocked |
| Delete case with financial transactions | Blocked |
| Invalid status transition (e.g., Closed → Open) | Blocked |

### Manual test script

1. Create client `CL-00001` (Jane Wanjiku, Active)
2. Create advocate `ADV-0001` (Litigation, Active, Max 5)
3. Create case: Client `CL-00001`, Advocate `ADV-0001`, Service `Litigation` (Retainer, 100,000)
4. Verify: Case No. `LEX-2026-00001`, Status Open, client details populated
5. Schedule hearing (future date) → verify Next Hearing Date
6. Create invoice → verify Total Invoiced and Outstanding
7. Register partial payment → verify invoice balance, case Total Paid, client Outstanding
8. Attempt Close Case → blocked (unpaid invoice)
9. Register final payment → Close Case → succeeds
10. Verify Case History entry and advocate Current Active Cases decremented

---

## Assessment Criteria

| Area | Marks |
|------|-------|
| Table and enum design | 15 |
| Relationships and keys | 10 |
| Triggers and validation | 20 |
| Codeunit architecture | 20 |
| Financial business logic | 15 |
| Transaction management | 10 |
| Error handling and security | 10 |
| **Total** | **100** |

---

## Project Structure

```
legal-case-management/
├── .vscode/
│   └── launch.json
├── app.json
├── README.md
├── src/
│   ├── Tables/
│   │   ├── LegalClient.Table.al
│   │   ├── LegalAdvocate.Table.al
│   │   ├── LegalCase.Table.al
│   │   ├── LegalService.Table.al
│   │   ├── CourtHearing.Table.al
│   │   ├── CaseExpense.Table.al
│   │   ├── LegalInvoice.Table.al
│   │   ├── LegalPayment.Table.al
│   │   ├── CaseHistory.Table.al
│   │   └── LegalSetup.Table.al
│   ├── Enums/
│   │   ├── ClientType.Enum.al
│   │   ├── ClientStatus.Enum.al
│   │   ├── Department.Enum.al
│   │   ├── BillingMethod.Enum.al
│   │   ├── CaseStatus.Enum.al
│   │   ├── CaseCategory.Enum.al
│   │   ├── CaseOutcome.Enum.al
│   │   ├── HearingType.Enum.al
│   │   ├── HearingStatus.Enum.al
│   │   ├── ExpenseType.Enum.al
│   │   ├── ApprovalStatus.Enum.al
│   │   ├── InvoiceStatus.Enum.al
│   │   ├── PaymentMethod.Enum.al
│   │   └── PaymentStatus.Enum.al
│   ├── Pages/
│   │   ├── LegalClients.Page.al
│   │   ├── LegalClientCard.Page.al
│   │   ├── LegalAdvocates.Page.al
│   │   ├── LegalCases.Page.al
│   │   ├── LegalCaseCard.Page.al
│   │   ├── LegalServices.Page.al
│   │   ├── CourtHearings.Page.al
│   │   ├── CaseExpenses.Page.al
│   │   ├── LegalInvoices.Page.al
│   │   └── LegalPayments.Page.al
│   ├── Codeunits/
│   │   └── LegalCaseManagement.Codeunit.al
│   ├── Reports/
│   │   └── CaseProfitability.Report.al
│   ├── Queries/
│   │   └── CaseProfitability.Query.al
│   └── PermissionSets/
│       ├── LegalClerk.PermissionSet.al
│       ├── LegalAdvocate.PermissionSet.al
│       ├── LegalPartner.PermissionSet.al
│       └── LegalFinance.PermissionSet.al
└── test/
    └── LegalCaseManagement.Test.al
```

---

## First Assignment

**Do not start writing all nine tables at once.**

Start with these three:

1. `Legal Client` — Table 50200
2. `Legal Advocate` — Table 50201
3. `Legal Case` — Table 50202

Implement:

- Primary keys
- Field definitions
- Table relations
- Relevant enums
- `OnInsert` trigger for Legal Case
- `OnValidate` trigger for Client No.
- `OnValidate` trigger for Advocate No.
- `OnValidate` trigger for Service Code (after creating the service table)

Then submit your code.

---

## Contributing

This is a **learning challenge**. Contributions should focus on:

- Correct AL patterns (table-level validation, not page-only logic)
- Concurrency safety (`LockTable`, transaction scope)
- Security and confidentiality
- Clear error messages with actionable `ErrorInfo`
- Test coverage

Before submitting a PR:

1. Ensure the extension compiles without warnings
2. Run the test suite
3. Verify no hardcoded VAT or fees
4. Verify No. Series usage (no manual incrementing)
5. Verify table triggers protect data integrity independent of pages

---

## License

MIT License — see [LICENSE](LICENSE) for details.

---

> **One rule:** The reviewer will not write the code for you immediately. They will review your implementation, identify problems, ask why you chose a particular AL approach, and give hints before showing corrections.
>
> They will particularly challenge your understanding of:
>
> - `Record.Validate()`
> - `Record.Get()`
> - `Record.FindFirst()`
> - `Record.SetRange()`
> - `Record.Insert(true)`
> - `Record.Modify(true)`
> - `Record.LockTable()`
> - `Codeunit.Run()`
> - `TryFunction`
> - `Commit()`
> - Event subscribers
> - Number Series management
>
> **Your goal is not just to make the extension compile. It is to build a legal practice management module that could realistically be deployed in a law firm.**

**Start with Table 50200, `Legal Client`. Submit your first implementation.**