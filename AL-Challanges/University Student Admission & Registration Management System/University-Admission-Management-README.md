# University Admission & Student Registration Management System

**Microsoft Dynamics 365 Business Central | AL Development Challenge**

## 1. Project Overview

The University Admission & Student Registration Management System is an advanced AL development project designed to automate the student admission and registration processes within a university.

The system manages prospective student applications, course selection, admission eligibility, application payments, admission approvals and student registration.

The project simulates a real-world ERP implementation using Microsoft Dynamics 365 Business Central.

It focuses on practical application of:

- AL Programming Language
- Tables and Table Relations
- Pages and Page Actions
- Table and Page Triggers
- Codeunits and Business Logic
- Field Validation and Automatic Data Population
- Number Series Management
- Transaction Management
- Error Handling
- Business Central Permissions
- Data Integrity and Audit Trails

## 2. Project Objectives

The primary objectives are to:

1. Automate university admission applications.
2. Maintain centralized student and course records.
3. Automatically populate related information when users select records.
4. Evaluate applicants against course-specific admission requirements.
5. Manage application fees and payment status.
6. Automate admission approval and student registration.
7. Prevent duplicate applications and student records.
8. Maintain an audit trail of admission decisions.
9. Enforce business rules at table and codeunit levels.
10. Provide a foundation for future university ERP integrations.

## 3. System Modules

### 3.1 Course Management

Manages the courses offered by the university.

Features:
- Create and maintain courses.
- Assign courses to departments.
- Define course duration.
- Configure minimum admission grades.
- Configure application and tuition fees.
- Manage available admission slots.
- Activate or deactivate courses.

### 3.2 Student Application Management

Manages prospective student applications.

Features:
- Generate unique application numbers.
- Capture applicant information.
- Select preferred courses.
- Automatically retrieve course information.
- Calculate applicant age.
- Validate applicant details.
- Track application status.

### 3.3 Admission Requirements Management

Defines admission requirements for individual courses.

Features:
- Configure minimum KCSE points.
- Configure minimum Mathematics grade.
- Configure minimum English grade.
- Define minimum and maximum applicant age.
- Activate or deactivate admission requirements.

### 3.4 Eligibility Assessment

Evaluates applicants against configured admission requirements.

Features:
- Convert KCSE grades into points.
- Calculate eligibility.
- Validate subject-specific requirements.
- Determine whether applicants qualify.
- Provide feedback when applicants fail to meet requirements.

### 3.5 Admission Approval

Manages the admission decision process.

Features:
- Submit applications for review.
- Approve eligible applications.
- Reject applications with reasons.
- Reopen rejected applications through an authorized process.
- Validate application payment status.
- Verify course availability.
- Generate student numbers.
- Automatically create student records.

### 3.6 Student Registration

Maintains successfully admitted students.

Features:
- Generate unique student numbers.
- Retrieve applicant information automatically.
- Link students to their original applications.
- Assign academic years.
- Maintain student status.
- Prevent duplicate student registration.

### 3.7 Admission History and Audit

Tracks admission-related changes.

Features:
- Record application status changes.
- Record previous and new statuses.
- Capture the user responsible for each change.
- Record timestamps.
- Preserve rejection and reopening history.

## 4. AL Objects Specification

### 4.1 Tables

| Object ID | Object Name | Description |
|---|---|---|
| 50120 | University Course | Stores university courses |
| 50121 | Admission Application | Stores applicant information |
| 50122 | University Student | Stores admitted students |
| 50123 | Admission Requirements | Stores course admission criteria |

### 4.2 Pages

| Object ID | Object Name | Page Type |
|---|---|---|
| 50120 | University Courses | List |
| 50121 | Admission Applications | List |
| 50122 | Admission Application Card | Card |
| 50123 | University Students | List |
| 50124 | University Student Card | Card |
| 50125 | Admission Requirements | List/Card |

### 4.3 Codeunits

| Object ID | Object Name | Responsibility |
|---|---|---|
| 50120 | Admission Management | Coordinates admission business processes |

Additional enums, tables, pages and codeunits may be introduced as the project evolves.

## 5. Key Business Rules

### Course Management

- Course codes must be unique.
- Course duration must be greater than zero.
- Fees cannot be negative.
- Inactive courses cannot receive applications.
- Available slots cannot be negative.

### Applicant Management

- Application numbers must be unique.
- Application dates should default to the current date.
- Applicants must be at least 16 years old.
- Required applicant information must be provided.
- Duplicate active applications for the same course and academic year must be prevented.

### Eligibility Assessment

- Eligibility must be evaluated against the selected course's admission requirements.
- Mathematics and English grades must meet the configured minimums.
- Applicant age must meet the configured requirements.
- Eligibility status must be updated when relevant information changes.

### Admission Approval

- Only eligible applicants can be approved.
- Application fees must be paid before approval.
- Course availability must be verified.
- An application must not be approved more than once.
- Student records must be created automatically upon successful approval.
- Course slots must be reduced following successful admission.

### Student Registration

- Student numbers must be unique.
- Each student must have an approved application.
- One application must not generate multiple student records.
- Student details must be copied from the original application.

## 6. Automatic Field Population

The system should minimize repetitive data entry.

| User Action | Expected Automatic Behaviour |
|---|---|
| Create application | Generate Application No. |
| Create application | Populate Application Date |
| Select Course Code | Populate Course Name |
| Select Course Code | Populate Department |
| Select Course Code | Populate Course Duration |
| Select Course Code | Populate Application Fee |
| Enter Date of Birth | Calculate applicant age |
| Enter academic grades | Recalculate eligibility |
| Approve application | Generate Student No. |
| Approve application | Create student record |
| Approve application | Copy applicant information |
| Register student | Link student to original application |

Automatic population should be implemented using appropriate table validation and centralized business logic.

## 7. Codeunit Responsibilities

The Admission Management codeunit will coordinate the main admission processes.

Expected procedures:

| Procedure | Responsibility |
|---|---|
| GenerateApplicationNo | Generate application numbers |
| PopulateCourseDetails | Retrieve and populate course information |
| CalculateEligibility | Evaluate applicant eligibility |
| ApproveApplication | Approve applications and register students |
| RejectApplication | Reject applications |
| ReopenApplication | Reopen rejected applications |
| GenerateStudentNo | Generate student numbers |
| CreateStudentRecord | Create the student record |
| ValidateCourseAvailability | Check available admission slots |

The codeunit should centralize business processes instead of duplicating logic across pages.

## 8. Trigger Implementation

The project must demonstrate appropriate use of AL triggers.

### Table Triggers

- `OnInsert`
- `OnModify`
- `OnDelete`
- `OnValidate`

### Page Triggers

- `OnOpenPage`
- `OnNewRecord`

### Page Action Triggers

- `OnAction`

Business rules must be enforced at the appropriate data and business logic levels.

Page triggers should primarily handle user interaction, while table triggers and codeunits should enforce data integrity and business processes.

## 9. Development Roadmap

### Phase 1: Data Modelling

- Create the four primary tables.
- Define required enums.
- Configure primary keys.
- Configure table relationships.
- Define secondary keys.
- Establish field properties.

### Phase 2: Table Triggers

- Implement automatic number generation.
- Implement default values.
- Implement field validation.
- Implement automatic course information population.
- Implement data integrity checks.

### Phase 3: Codeunit Development

- Implement application number generation.
- Implement course information retrieval.
- Implement eligibility assessment.
- Implement admission approval.
- Implement admission rejection.
- Implement student registration.

### Phase 4: Page Development

- Create list pages.
- Create card pages.
- Organize fields into logical groups.
- Implement page actions.
- Configure conditional action visibility.

### Phase 5: Advanced Functionality

- Implement proper Number Series management.
- Implement admission history.
- Implement duplicate prevention.
- Implement transaction handling.
- Implement concurrency protection.
- Configure permission sets.

### Phase 6: Testing and Validation

- Test valid applications.
- Test invalid applicant information.
- Test eligibility calculations.
- Test admission approval.
- Test duplicate applications.
- Test insufficient course slots.
- Test failed transactions.
- Test multiple-user scenarios.

## 10. Advanced Technical Requirements

The project should demonstrate understanding of:

- Record data types and record manipulation.
- `Get()`, `FindFirst()`, `FindSet()` and `SetRange()`.
- `Validate()`, `Insert()` and `Modify()`.
- `TestField()` and `FieldError()`.
- `Init()` and `TransferFields()`.
- `LockTable()` and concurrency control.
- Number Series management.
- `TryFunction` and error handling.
- Database transaction integrity.
- Event subscribers.
- Permission sets.
- Standard Business Central development practices.

## 11. Testing Scenarios

The following scenarios must be tested before considering the system complete.

| Scenario | Expected Result |
|---|---|
| Create a new application | Application number generated |
| Select an active course | Course details populated |
| Select an inactive course | Application rejected |
| Enter invalid date of birth | Validation error |
| Enter qualifying grades | Applicant marked Eligible |
| Enter non-qualifying grades | Applicant marked Not Eligible |
| Approve an unpaid application | Approval prevented |
| Approve an ineligible applicant | Approval prevented |
| Approve a valid application | Student record created |
| Approve the same application twice | Duplicate registration prevented |
| Admit a student when no slots remain | Admission prevented |
| Reject an application | Rejection reason recorded |
| Reopen a rejected application | Status changed to Under Review |
| Two users request the last slot | Only one admission succeeds |

## 12. Assessment Criteria

The project will be evaluated out of 100 marks.

| Assessment Area | Marks |
|---|---:|
| AL Object Structure | 10 |
| Table Design and Relationships | 15 |
| Field Validation | 15 |
| Trigger Implementation | 15 |
| Codeunit Architecture | 20 |
| Business Logic Correctness | 15 |
| Error Handling and Transactions | 10 |
| **Total** | **100** |

## 13. Expected Deliverables

The completed project should contain:

- AL source code.
- Table and page objects.
- Codeunit implementations.
- Required enums.
- Permission sets.
- Test codeunits.
- Sample course and admission data.
- Project documentation.
- Installation and deployment instructions.

## 14. Project Development Rules

1. Implement the project incrementally.
2. Do not place all business logic inside page triggers.
3. Avoid unnecessary duplication of business logic.
4. Use standard Business Central functionality wherever appropriate.
5. Validate data before modifying related records.
6. Use meaningful error messages.
7. Protect against duplicate records.
8. Consider multi-user environments.
9. Maintain proper transaction integrity.
10. Test each module before proceeding to the next phase.

## 15. Getting Started

### Prerequisites

- Microsoft Dynamics 365 Business Central (BC28).
- Visual Studio Code.
- AL Language Extension.
- Business Central AL development environment.
- Access to a Business Central development server.

### Setup

1. Create a new AL project in Visual Studio Code.
2. Configure the `app.json` file.
3. Set the appropriate application and platform versions.
4. Configure the Business Central server connection.
5. Download the required symbols.
6. Begin implementing the project objects.

## 16. Project Completion Goal

The final deliverable should be a functional University Admission & Student Registration Management extension for Microsoft Dynamics 365 Business Central.

The system should demonstrate the ability to design, implement, validate and maintain a multi-table ERP application using AL.

**The objective is not simply to create tables and pages. It is to develop a complete business process with centralized logic, automated workflows, reliable transactions and proper data integrity.**

---

**Project:** University Admission & Student Registration Management System  
**Platform:** Microsoft Dynamics 365 Business Central  
**Language:** AL  
**Object ID Range:** 50120–50125  
**Difficulty:** Advanced  
**Project Type:** ERP Development Challenge
