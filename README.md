# Microsoft Dynamics 365 Business Central 26 + AL Local Development Setup Guide

> **Purpose:** A beginner-friendly, detailed reference for setting up Microsoft Dynamics 365 Business Central 26 (BC260) locally, connecting an AL project in Visual Studio Code, downloading symbols, compiling extensions, publishing/debugging them, and troubleshooting the configuration issues encountered during setup.
>
> **Environment documented:** Windows + Business Central 26 + SQL Server + Visual Studio Code + AL Language.
>
> **Last documented:** 7 October 2026

---

## Table of Contents

1. [What This Setup Is](#1-what-this-setup-is)
2. [Architecture Overview](#2-architecture-overview)
3. [Environment Details](#3-environment-details)
4. [Prerequisites](#4-prerequisites)
5. [Verify Business Central Services](#5-verify-business-central-services)
6. [Business Central Server Configuration](#6-business-central-server-configuration)
7. [Developer Services Configuration](#7-developer-services-configuration)
8. [HTTP.sys URL Reservations](#8-httpsys-url-reservations)
9. [Verify Ports](#9-verify-ports)
10. [Verify the Business Central Web Client](#10-verify-the-business-central-web-client)
11. [Set Up the AL Project](#11-set-up-the-al-project)
12. [Understanding app.json](#12-understanding-appjson)
13. [Understanding launch.json](#13-understanding-launchjson)
14. [Working app.json](#14-working-appjson)
15. [Working launch.json](#15-working-launchjson)
16. [Download Symbols](#16-download-symbols)
17. [Understanding Symbols](#17-understanding-symbols)
18. [Create a First AL Object](#18-create-a-first-al-object)
19. [Build/Package the Extension](#19-buildpackage-the-extension)
20. [Publish and Debug with F5](#20-publish-and-debug-with-f5)
21. [Understanding Package vs Publish](#21-understanding-package-vs-publish)
22. [Runtime Compatibility Issue](#22-runtime-compatibility-issue)
23. [Application Version Compatibility](#23-application-version-compatibility)
24. [Why the Hello World Page Was Not Initially Visible](#24-why-the-hello-world-page-was-not-initially-visible)
25. [Troubleshooting Guide](#25-troubleshooting-guide)
26. [Useful PowerShell Commands](#26-useful-powershell-commands)
27. [Common Mistakes to Avoid](#27-common-mistakes-to-avoid)
28. [AL Development Mental Model](#28-al-development-mental-model)
29. [Business Central and AL Concepts](#29-business-central-and-al-concepts)
30. [Companies and Extensions](#30-companies-and-extensions)
31. [Recommended Beginner Learning Path](#31-recommended-beginner-learning-path)
32. [Final Setup Checklist](#32-final-setup-checklist)

---

# 1. What This Setup Is

This guide documents a local Business Central development environment where:

- Business Central 26 runs on the Windows machine.
- SQL Server stores the Business Central database.
- The Business Central Server service runs the ERP application layer.
- The Business Central Web Client provides the user interface.
- Developer Services allow AL/Visual Studio Code to communicate with Business Central.
- Visual Studio Code contains the AL project.
- AL source code is compiled into an `.app` extension package.
- The extension is published to the local Business Central environment.

The overall development flow is:

```text
Write AL code
     ↓
AL: Package
     ↓
AL Compiler
     ↓
.app extension package
     ↓
F5 / Publish
     ↓
Business Central Developer Services
     ↓
Business Central BC260
     ↓
Extension installed/updated
     ↓
Test in Business Central
```

---

# 2. Architecture Overview

A useful way to understand the local environment is:

```text
Windows PC
│
├── SQL Server
│   └── BCDEMO
│       └── Demo Database BC (26-0)
│
├── Business Central Server
│   └── Server Instance: BC260
│
├── Business Central Web Client
│   └── http://localhost:8080/BC260
│
└── Visual Studio Code
    └── AL Project
        ├── app.json
        ├── .vscode/launch.json
        ├── *.al
        └── .alpackages/
```

There are several different communication paths involved:

```text
Browser
   ↓
Client Services
   ↓
Business Central Server

VS Code / AL
   ↓
Developer Services :7049
   ↓
Business Central Server
   ↓
SQL Server
```

This distinction is important because a browser working does **not automatically mean** that AL development is correctly configured. The Web Client and Developer Services are separate parts of the environment.

---

# 3. Environment Details

The working local environment documented during setup uses the following values.

| Component | Value |
|---|---|
| Business Central version | 26 |
| Server instance | `BC260` |
| Business Central Web Client | `http://localhost:8080/BC260` |
| SQL Server instance | `DESKTOP-7JCNS1\\BCDEMO` |
| Database | `Demo Database BC (26-0)` |
| Tenant | `default` |
| Client Services port | `7085` |
| Management Services port | `7045` |
| Developer Services port | `7049` |
| Authentication | Windows |
| AL project | `C:\Users\Jenny\Documents\AL\ALProject1` |
| BC installation directory | `C:\Program Files\Microsoft Dynamics 365 Business Central\260\Service` |
| Main BC configuration | `CustomSettings.config` |

> **Important:** If this guide is reused on another machine, do not blindly copy the machine-specific values. Server names, database names, ports, users, paths, and service accounts may be different.

---

# 4. Prerequisites

Before setting up AL development, make sure the following are available.

## 4.1 Business Central

A working Business Central 26 installation is required.

The local server instance in this setup is:

```text
BC260
```

## 4.2 SQL Server

The Business Central database is stored in SQL Server.

This setup uses:

```text
DESKTOP-7JCNS1\BCDEMO
```

with database:

```text
Demo Database BC (26-0)
```

## 4.3 Visual Studio Code

Visual Studio Code is used for AL development.

## 4.4 AL Language extension

Install the Microsoft **AL Language** extension in Visual Studio Code.

## 4.5 Windows permissions

Some configuration tasks require an elevated PowerShell or Command Prompt, especially:

- editing protected Business Central configuration files
- restarting Windows services
- adding HTTP.sys URL reservations
- inspecting service/network configuration

---

# 5. Verify Business Central Services

Before troubleshooting AL, verify that the underlying Business Central services are running.

Open PowerShell and run:

```powershell
Get-Service -Name 'MSSQL$BCDEMO','SQLBrowser','MicrosoftDynamicsNavServer$BC260' |
Select-Object Name,Status,StartType
```

The expected result is approximately:

```text
Name                                      Status    StartType
----                                      ------    ---------
MicrosoftDynamicsNavServer$BC260         Running   Automatic
MSSQL$BCDEMO                              Running   Automatic
SQLBrowser                                Running   Automatic
```

The three services have different responsibilities:

### SQL Server

```text
MSSQL$BCDEMO
```

Stores the Business Central database.

### SQL Browser

```text
SQLBrowser
```

Helps clients discover SQL Server instances when required.

### Business Central Server

```text
MicrosoftDynamicsNavServer$BC260
```

Runs the Business Central application/server instance.

---

# 6. Business Central Server Configuration

The main configuration file used in this setup is:

```text
C:\Program Files\Microsoft Dynamics 365 Business Central\260\Service\CustomSettings.config
```

Important configuration entries are:

```xml
<add key="ServerInstance" value="BC260"/>

<add key="ClientServicesPort" value="7085"/>

<add key="ManagementServicesPort" value="7045"/>

<add key="ManagementServicesEnabled" value="true"/>

<add key="ClientServicesEnabled" value="true"/>

<add key="ClientServicesSSLEnabled" value="false"/>

<add key="DeveloperServicesPort" value="7049"/>

<add key="DeveloperServicesMaxRequestLength" value="419430400"/>

<add key="DeveloperServicesEnabled" value="true"/>

<add key="DeveloperServicesSSLEnabled" value="false"/>

<add key="ClientServicesCredentialType" value="Windows"/>
```

## 6.1 What the important settings mean

### ServerInstance

```xml
<add key="ServerInstance" value="BC260"/>
```

Identifies the Business Central server instance.

### ClientServicesPort

```xml
<add key="ClientServicesPort" value="7085"/>
```

Defines the client-services communication port.

### ManagementServicesPort

```xml
<add key="ManagementServicesPort" value="7045"/>
```

Defines the management-services port.

### DeveloperServicesPort

```xml
<add key="DeveloperServicesPort" value="7049"/>
```

This is especially important for AL development.

### DeveloperServicesEnabled

```xml
<add key="DeveloperServicesEnabled" value="true"/>
```

Must be enabled for AL development operations such as symbol retrieval and extension publishing through Developer Services.

---

# 7. Developer Services Configuration

One of the problems encountered during setup was that AL could not communicate correctly with the local Developer Services endpoint.

The AL tooling was trying to access:

```text
http://localhost:7049/BC260/dev/
```

The important settings were:

```xml
<add key="DeveloperServicesPort" value="7049"/>
<add key="DeveloperServicesEnabled" value="true"/>
<add key="DeveloperServicesSSLEnabled" value="false"/>
```

After changing the configuration, the Business Central Server service must be restarted.

```powershell
Restart-Service 'MicrosoftDynamicsNavServer$BC260'
```

Then verify the service:

```powershell
Get-Service 'MicrosoftDynamicsNavServer$BC260' |
Select-Object Name,Status,StartType
```

Expected:

```text
Running
```

---

# 8. HTTP.sys URL Reservations

Another important issue encountered was the Business Central Server service failing to start correctly because the required HTTP.sys URL reservations were missing.

The Business Central service was running under:

```text
NT AUTHORITY\NETWORK SERVICE
```

The required URL reservations were added using an elevated Command Prompt or PowerShell:

```cmd
netsh http add urlacl url=http://+:7049/BC260/dev/ user="NT AUTHORITY\NETWORK SERVICE"
```

and:

```cmd
netsh http add urlacl url=http://+:7049/BC260/devhealth/ user="NT AUTHORITY\NETWORK SERVICE"
```

Then verify them:

```cmd
netsh http show urlacl | findstr /i "7049"
```

You should see entries corresponding to:

```text
/BC260/dev/
/BC260/devhealth/
```

## 8.1 Why HTTP.sys matters

Windows uses HTTP.sys to manage HTTP listeners and URL reservations.

Business Central's services need to bind to their configured URLs. The service account must have permission to use those endpoints.

Therefore, if Business Central fails to start after enabling Developer Services, check the service account and HTTP URL reservations before changing unrelated settings.

---

# 9. Verify Ports

You can check whether Windows has a listener on a port with PowerShell.

## 9.1 Developer Services port

```powershell
Get-NetTCPConnection -LocalPort 7049 -State Listen -ErrorAction SilentlyContinue |
Select-Object LocalAddress,LocalPort,OwningProcess
```

## 9.2 Web/client port

```powershell
Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue |
Select-Object LocalAddress,LocalPort,OwningProcess
```

A missing listener should be investigated together with the Business Central Server status and configuration. Do not immediately assume that the port itself is the root cause.

---

# 10. Verify the Business Central Web Client

Open:

```text
http://localhost:8080/BC260
```

If the web client opens, that confirms that the client side of the Business Central installation is reachable.

However, AL development also requires Developer Services.

Keep these two URLs conceptually separate:

```text
Web Client:
http://localhost:8080/BC260
```

and:

```text
Developer Services:
http://localhost:7049/BC260/dev/
```

The first is for the Business Central user interface.

The second is used by development tooling.

---

# 11. Set Up the AL Project

The AL project used for this setup is:

```text
C:\Users\Jenny\Documents\AL\ALProject1
```

A typical structure is:

```text
ALProject1
│
├── app.json
│
├── .vscode
│   └── launch.json
│
├── HelloWorld.al
│
└── .alpackages
```

## 11.1 Important files

### app.json

Defines what the extension is.

It contains information such as:

- Extension ID
- Name
- Publisher
- Version
- Application target
- Platform target
- Runtime
- ID ranges
- Dependencies
- Features

### launch.json

Defines how Visual Studio Code connects to and runs the project.

It contains information such as:

- Server
- Server instance
- Authentication
- Tenant
- Environment
- Startup object
- Debugging options

### .alpackages

Contains downloaded Business Central symbol packages.

### `.al` files

Contain the actual AL source code.

---

# 12. Understanding app.json

Think of `app.json` as answering:

> **What is my extension?**

It describes the extension itself.

Examples of important properties:

```json
"id": "...",
"name": "ALProject1",
"publisher": "Default Publisher",
"version": "1.0.0.0",
"platform": "1.0.0.0",
"application": "26.0.0.0",
"runtime": "15.2"
```

The `idRanges` section tells Business Central which object ID range the extension can use:

```json
"idRanges": [
  {
    "from": 50100,
    "to": 50149
  }
]
```

For a learning project, this gives a range for custom objects such as:

```text
Page 50100
Table 50100
Codeunit 50100
```

---

# 13. Understanding launch.json

Think of `launch.json` as answering:

> **Where and how do I run my extension?**

For local development, the important values are:

```json
"environmentType": "OnPrem",
"server": "http://localhost:8080",
"serverInstance": "BC260",
"authentication": "Windows",
"tenant": "default"
```

## Important distinction

Use:

```json
"server": "http://localhost:8080"
```

and:

```json
"serverInstance": "BC260"
```

Do **not** normally put the server instance into the server URL like this:

```json
"server": "http://localhost:8080/BC260"
```

The server instance is supplied separately through `serverInstance`.

---

# 14. Working app.json

The project configuration that successfully matched the local BC26 environment is:

```json
{
  "id": "8f7d35de-0284-47f8-9c1e-b04a442493fa",
  "name": "ALProject1",
  "publisher": "Default Publisher",
  "version": "1.0.0.0",
  "brief": "",
  "description": "",
  "privacyStatement": "",
  "EULA": "",
  "help": "",
  "url": "",
  "logo": "",
  "dependencies": [],
  "screenshots": [],
  "platform": "1.0.0.0",
  "application": "26.0.0.0",
  "idRanges": [
    {
      "from": 50100,
      "to": 50149
    }
  ],
  "resourceExposurePolicy": {
    "allowDebugging": true,
    "allowDownloadingSource": true,
    "includeSourceInSymbolFile": true
  },
  "runtime": "15.2",
  "features": [
    "NoImplicitWith"
  ]
}
```

> **Note:** The exact extension ID and object ID range are project-specific. The important environment compatibility values for this documented BC26 setup are the `application` and `runtime` values.

---

# 15. Working launch.json

The local configuration is:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "BC260 Local",
      "request": "launch",
      "type": "al",
      "environmentType": "OnPrem",
      "server": "http://localhost:8080",
      "serverInstance": "BC260",
      "authentication": "Windows",
      "startupObjectId": 22,
      "startupObjectType": "Page",
      "breakOnError": "All",
      "launchBrowser": true,
      "enableLongRunningSqlStatements": true,
      "enableSqlInformationDebugger": true,
      "tenant": "default",
      "usePublicURLFromServer": true
    },
    {
      "name": "Microsoft cloud sandbox",
      "request": "launch",
      "type": "al",
      "environmentType": "Sandbox",
      "environmentName": "sandbox",
      "startupObjectId": 22,
      "startupObjectType": "Page",
      "breakOnError": "All",
      "launchBrowser": true,
      "enableLongRunningSqlStatements": true,
      "enableSqlInformationDebugger": true
    }
  ]
}
```

For the local installation, select:

```text
BC260 Local
```

Do not select the cloud sandbox configuration when you intend to work against the local BC260 server.

---

# 16. Download Symbols

After `app.json` and `launch.json` are correctly configured:

1. Open the AL project in Visual Studio Code.
2. Press:

```text
Ctrl + Shift + P
```

3. Search for:

```text
AL: Download Symbols
```

4. Run the command.

If successful, symbol packages will be downloaded into:

```text
.alpackages
```

The symbols allow the AL development environment to understand the existing Business Central application objects.

---

# 17. Understanding Symbols

Symbols are metadata/reference information about existing Business Central objects.

They provide the information the AL compiler and VS Code need to work with objects such as:

- Tables
- Pages
- Fields
- Codeunits
- Enums
- Reports
- Procedures
- Other application objects

For example, if your AL project wants to extend the standard Customer table, the development environment needs to know what that table and its fields look like.

A useful analogy is a programming library reference:

```text
Your AL Extension
       ↓
Needs existing BC objects
       ↓
Symbols describe those objects
       ↓
AL compiler can reference them
```

Symbols are not the same as copying the complete Business Central source code into your project.

---

# 18. Create a First AL Object

A simple first exercise is a Hello World page.

Create:

```text
HelloWorld.al
```

with:

```al
page 50100 "Hello World"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Hello World';

    layout
    {
        area(Content)
        {
            group(Hello)
            {
                Caption = 'Welcome';

                field(Message; MessageText)
                {
                    ApplicationArea = All;
                    Caption = 'Message';
                }
            }
        }
    }

    var
        MessageText: Text[100];

    trigger OnOpenPage()
    begin
        MessageText := 'Hello from my AL project!';
    end;
}
```

This small page introduces several important AL concepts:

```text
Page
 ├── PageType
 ├── ApplicationArea
 ├── UsageCategory
 ├── layout
 │   └── field
 ├── variable
 └── trigger
```

---

# 19. Build/Package the Extension

AL does not use the same workflow as a typical Node.js project.

You do not normally run:

```text
npm run build
```

Instead, in Visual Studio Code:

```text
Ctrl + Shift + B
```

Then select:

```text
AL: Package
```

The compiler should create the extension package.

A successful build produced output similar to:

```text
Microsoft (R) AL Compiler version 18.0.43.1464

Success: The package is created.
```

This means the AL source code successfully compiled into a package.

---

# 20. Publish and Debug with F5

After selecting:

```text
BC260 Local
```

press:

```text
F5
```

The AL extension should communicate with Developer Services.

A healthy connection produces output similar to:

```text
Targeting server 'http://localhost:8080', server instance 'BC260' and tenant 'default'.
Using Windows authentication.
Sending request to http://localhost:7049/BC260/dev/metadata?tenant=default
Publishing package to tenant 'default'
```

This confirms that VS Code is communicating with the local Business Central environment.

If publishing succeeds, Business Central should open and the extension can be tested.

---

# 21. Understanding Package vs Publish

This distinction is very important for beginners.

## AL: Package

```text
AL source code
      ↓
AL compiler
      ↓
.app package
```

It proves that the source can be compiled/package-created.

## F5 / Publish

```text
AL source code
      ↓
Compile
      ↓
Publish
      ↓
Business Central
      ↓
Extension installed/updated
```

Therefore:

> A successful package does not automatically mean the extension has been installed in Business Central.

If compilation succeeds but F5 fails, the extension may not exist in Business Central yet.

---

# 22. Runtime Compatibility Issue

One of the major issues encountered was a runtime compatibility error during F5 publishing.

The publish request reached Business Central successfully, but installation failed with:

```text
Error: Unprocessable Entity

Publishing failed due to:

The runtime version of the extension package is currently set to '18.0'.
The runtime version must be set to '15.2' or earlier in the app.json file in order to install the extension package on this server.
```

This was important because it proved that the connection itself was working.

The successful sequence was:

```text
VS Code
   ↓
launch.json
   ↓
http://localhost:8080
   ↓
BC260
   ↓
Developer Services :7049
   ↓
Windows authentication
   ↓
Publish request
   ↓
Runtime compatibility check
   ↓
FAILED
```

The problem was therefore not:

- the Wi-Fi connection
- the browser
- SQL connectivity
- Windows authentication
- Developer Services connectivity

The issue was the extension runtime version.

## Fix

Change in `app.json`:

```json
"runtime": "18.0"
```

to:

```json
"runtime": "15.2"
```

Then:

1. Save `app.json`.
2. Run `Ctrl + Shift + B`.
3. Select `AL: Package`.
4. Confirm packaging succeeds.
5. Press `F5`.
6. Test the extension in Business Central.

---

# 23. Application Version Compatibility

Another important issue was targeting the wrong Business Central application version.

The project had previously been configured with:

```json
"application": "29.0.0.0"
```

while the local environment was Business Central 26.

The project was corrected to:

```json
"application": "26.0.0.0"
```

After this correction, AL symbols were successfully downloaded.

## Rule to remember

When developing against a local BC26 environment, the application target needs to be compatible with that environment.

For this documented environment:

```json
"application": "26.0.0.0"
```

Do not change the application version randomly to fix a runtime error. `application` and `runtime` solve different compatibility questions.

---

# 24. Why the Hello World Page Was Not Initially Visible

After creating the Hello World page, it was initially not visible in Business Central.

The reason was that the first F5 publish attempt failed because of the runtime version.

The sequence was:

```text
HelloWorld.al
     ↓
AL Package
     ↓
SUCCESS
     ↓
F5
     ↓
Publish attempted
     ↓
Runtime 18.0 rejected
     ↓
Publish failed
     ↓
Extension not installed
     ↓
Hello World page not available
```

This illustrates an important troubleshooting principle:

> **Successful compilation does not prove successful deployment.**

After the runtime is corrected and F5 successfully publishes the extension, search Business Central for:

```text
Hello World
```

---

# 25. Troubleshooting Guide

## 25.1 Problem: `configurations` cannot be used in `app.json`

### Symptom

VS Code reports an error similar to:

```text
Property configuration/configurations cannot be used in this context.
```

### Cause

The launch configuration was placed inside `app.json`.

### Fix

Keep:

```text
app.json
```

for application metadata.

Put:

```text
configurations
```

inside:

```text
.vscode/launch.json
```

---

## 25.2 Problem: AL cannot connect to `localhost:7049`

### Check

Verify:

```xml
<add key="DeveloperServicesEnabled" value="true"/>
```

and:

```xml
<add key="DeveloperServicesPort" value="7049"/>
```

Then check:

```powershell
Get-Service 'MicrosoftDynamicsNavServer$BC260' |
Select-Object Name,Status,StartType
```

Also check URL reservations:

```cmd
netsh http show urlacl | findstr /i "7049"
```

---

## 25.3 Problem: Business Central Server will not start

One cause encountered was missing HTTP.sys URL reservations.

First identify the Business Central service account and verify that the URL reservation is configured for that account.

For the documented setup, the account was:

```text
NT AUTHORITY\NETWORK SERVICE
```

Reservations used:

```cmd
netsh http add urlacl url=http://+:7049/BC260/dev/ user="NT AUTHORITY\NETWORK SERVICE"

netsh http add urlacl url=http://+:7049/BC260/devhealth/ user="NT AUTHORITY\NETWORK SERVICE"
```

Then restart the Business Central Server.

---

## 25.4 Problem: Runtime version is too new

### Error

```text
The runtime version of the extension package is currently set to '18.0'.
The runtime version must be set to '15.2' or earlier.
```

### Fix

Use:

```json
"runtime": "15.2"
```

Then package and publish again.

---

## 25.5 Problem: Symbols do not download

Check these in order:

1. Business Central Server is running.
2. Developer Services are enabled.
3. Port 7049 is configured correctly.
4. HTTP.sys reservations are correct.
5. `launch.json` points to the correct local server.
6. `serverInstance` is `BC260`.
7. `authentication` is `Windows`.
8. The `application` version is compatible with BC26.
9. The correct AL project is open.

Then run:

```text
AL: Download Symbols
```

---

## 25.6 Problem: Browser says `localhost refused to connect`

Check the Business Central Server service:

```powershell
Get-Service 'MicrosoftDynamicsNavServer$BC260'
```

If it is stopped, inspect why it stopped instead of changing AL project files first.

Then check the client configuration and port.

The documented Web Client URL is:

```text
http://localhost:8080/BC260
```

---

## 25.7 Problem: Extension compiles but cannot be found in Business Central

Remember:

```text
Package ≠ Publish
```

Run:

```text
F5
```

and inspect the AL Output/Debug Console.

Look for:

```text
Publishing package...
```

and confirm that no error occurs afterward.

---

## 25.8 Problem: AL project targets the wrong Business Central version

If the environment is BC26 but the project targets a newer application version, symbol/download/publishing problems may occur.

For this environment:

```json
"application": "26.0.0.0"
```

---

## 25.9 Problem: A page/object ID is rejected

Check the `idRanges` section in `app.json`.

For this learning project:

```json
"idRanges": [
  {
    "from": 50100,
    "to": 50149
  }
]
```

An object such as:

```al
page 50100 "Hello World"
```

must fall inside the allowed range.

---

# 26. Useful PowerShell and Command Prompt Commands

## Check the main services

```powershell
Get-Service -Name 'MSSQL$BCDEMO','SQLBrowser','MicrosoftDynamicsNavServer$BC260' |
Select-Object Name,Status,StartType
```

## Restart Business Central Server

```powershell
Restart-Service 'MicrosoftDynamicsNavServer$BC260'
```

## Check Developer Services port

```powershell
Get-NetTCPConnection -LocalPort 7049 -State Listen -ErrorAction SilentlyContinue |
Select-Object LocalAddress,LocalPort,OwningProcess
```

## Check client port

```powershell
Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue |
Select-Object LocalAddress,LocalPort,OwningProcess
```

## Check HTTP URL reservations

```cmd
netsh http show urlacl | findstr /i "7049"
```

## Add Developer Services URL reservation

```cmd
netsh http add urlacl url=http://+:7049/BC260/dev/ user="NT AUTHORITY\NETWORK SERVICE"
```

## Add Developer Health URL reservation

```cmd
netsh http add urlacl url=http://+:7049/BC260/devhealth/ user="NT AUTHORITY\NETWORK SERVICE"
```

---

# 27. Common Mistakes to Avoid

## Mistake 1: Putting `launch.json` settings into `app.json`

Remember:

```text
app.json
→ What is the extension?

launch.json
→ Where/how should it run?
```

---

## Mistake 2: Putting `/BC260` in the `server` value

Use:

```json
"server": "http://localhost:8080",
"serverInstance": "BC260"
```

not:

```json
"server": "http://localhost:8080/BC260"
```

---

## Mistake 3: Assuming package means installed

```text
AL: Package
```

only proves that the extension was compiled/packaged.

Use:

```text
F5
```

to publish/debug against the configured environment.

---

## Mistake 4: Changing the application version to fix a runtime error

These are different settings:

```json
"application": "26.0.0.0"
```

and:

```json
"runtime": "15.2"
```

If the error specifically says the runtime is too new, change the runtime rather than changing the application target.

---

## Mistake 5: Assuming the browser proves AL is configured

The browser uses the client side of Business Central.

AL also needs Developer Services.

```text
Browser
→ Client Services

AL / VS Code
→ Developer Services
```

---

## Mistake 6: Changing many settings at once

When troubleshooting, make one change at a time and test it.

Otherwise, it becomes difficult to know which change fixed the problem.

---

# 28. AL Development Mental Model

A useful mental model is:

```text
                 VISUAL STUDIO CODE
                         │
                         │ AL Language
                         ↓
                    AL PROJECT
                         │
              ┌──────────┴──────────┐
              │                     │
          app.json             launch.json
              │                     │
       What is the app?       Where do I run it?
              │                     │
              └──────────┬──────────┘
                         ↓
                    AL Compiler
                         │
                         ↓
                     .app file
                         │
                         ↓
                Developer Services
                    Port 7049
                         │
                         ↓
                  Business Central
                      BC260
                         │
                         ↓
                       Tenant
                      default
                         │
                         ↓
                    Companies
```

---

# 29. Business Central and AL Concepts

## 29.1 Business Central

Business Central is the ERP platform.

It already provides standard functionality for areas such as:

- Finance
- Sales
- Purchasing
- Inventory
- Customers
- Vendors
- Warehousing
- Projects
- Manufacturing
- Service management
- Reporting

You normally do not rebuild Business Central from scratch.

You configure and extend it.

---

## 29.2 AL

AL stands for **Application Language**.

It is Microsoft's programming language for developing Business Central extensions.

The typical relationship is:

```text
Business Central
├── Microsoft standard functionality
└── Your AL extension
```

---

## 29.3 AL extension

An AL project is a development workspace.

The project is compiled into an `.app` extension package.

The extension is then published to Business Central.

```text
AL Project
    ↓
AL source code
    ↓
Compile/package
    ↓
.app package
    ↓
Publish
    ↓
Business Central
```

---

## 29.4 Important AL object types

### Table

Defines/stores structured business data.

```text
Table
 ↓
Fields
 ↓
Records
```

### Page

Provides the user interface for viewing/managing data.

```text
Table
 ↓
Page
 ↓
User
```

### TableExtension

Adds fields or behavior to an existing Business Central table.

### PageExtension

Adds or changes UI elements on an existing Business Central page.

### Codeunit

Contains business logic/procedures.

### Report

Produces business reports/output.

### Query

Retrieves structured data.

### Enum

Defines a controlled set of values.

---

# 30. Companies and Extensions

Business Central can contain multiple companies.

Conceptually:

```text
Business Central
│
├── Company A
│   └── Company A data
│
└── Company B
    └── Company B data
```

An AL extension is generally installed at the Business Central environment/tenant level rather than being installed separately into each company.

Therefore, the same extension can be available to multiple companies.

The extension can then use company context and company-specific setup where required.

For example:

```text
One Extension
      │
      ├── Company A → Feature enabled
      │
      └── Company B → Feature disabled
```

For learning, this can later be implemented using company-specific configuration and permissions.

---

# 31. Recommended Beginner Learning Path

Do not try to learn the entire Business Central platform at once.

A sensible progression is:

```text
1. AL variables and data types
        ↓
2. Tables
        ↓
3. Fields
        ↓
4. Records
        ↓
5. Pages
        ↓
6. Triggers
        ↓
7. Codeunits
        ↓
8. TableExtensions
        ↓
9. PageExtensions
        ↓
10. Enums
        ↓
11. Reports
        ↓
12. Permissions
        ↓
13. Companies and company-specific configuration
        ↓
14. Multiple extensions/applications
        ↓
15. APIs and integrations
        ↓
16. Deployment to client environments
```

The most important beginner relationships are:

```text
TABLE
  ↓
stores data

PAGE
  ↓
shows/manages data

CODEUNIT
  ↓
processes data/business rules

EXTENSION
  ↓
adds or changes functionality

BUSINESS CENTRAL
  ↓
runs the complete ERP application
```

---

# 32. Final Setup Checklist

Before starting an AL development session, verify:

- [ ] SQL Server is running.
- [ ] SQLBrowser is running.
- [ ] Business Central Server `BC260` is running.
- [ ] Business Central Web Client opens at `http://localhost:8080/BC260`.
- [ ] Developer Services are enabled.
- [ ] Developer Services use port `7049`.
- [ ] HTTP.sys URL reservations exist for the Developer Services endpoints.
- [ ] Visual Studio Code is installed.
- [ ] AL Language extension is installed.
- [ ] The correct AL project is open.
- [ ] `app.json` is valid.
- [ ] `.vscode/launch.json` is valid.
- [ ] `server` is `http://localhost:8080`.
- [ ] `serverInstance` is `BC260`.
- [ ] Authentication is `Windows`.
- [ ] Tenant is `default`.
- [ ] Application target is compatible with BC26.
- [ ] Runtime is compatible with the local server.
- [ ] Symbols have been downloaded.
- [ ] AL code packages successfully.
- [ ] F5 publishes successfully.
- [ ] The extension/page can be found and tested in Business Central.

---

# Quick Reference

## Business Central Web Client

```text
http://localhost:8080/BC260
```

## Developer Services

```text
http://localhost:7049/BC260/dev/
```

## Business Central Server service

```text
MicrosoftDynamicsNavServer$BC260
```

## SQL Server service

```text
MSSQL$BCDEMO
```

## Business Central configuration

```text
C:\Program Files\Microsoft Dynamics 365 Business Central\260\Service\CustomSettings.config
```

## AL project

```text
C:\Users\Jenny\Documents\AL\ALProject1
```

## Download symbols

```text
Ctrl + Shift + P
→ AL: Download Symbols
```

## Package

```text
Ctrl + Shift + B
→ AL: Package
```

## Publish/debug

```text
F5
```

## Local launch configuration

```text
BC260 Local
```

## Application target

```json
"application": "26.0.0.0"
```

## Runtime used for the documented environment

```json
"runtime": "15.2"
```

---

# Troubleshooting Decision Tree

When AL is not working, use this order instead of changing everything at once:

```text
Can Business Central open in the browser?
          │
       NO │ YES
          │  │
          │  └───────────────┐
          ↓                  ↓
   Check BC Server       Can AL reach :7049?
   and SQL services           │
                              │
                         NO   │   YES
                          │   │
                          ↓   └───────────────┐
                  Check Developer            ↓
                  Services + HTTP.sys   Can symbols download?
                  + port 7049                │
                                             │
                                        NO   │   YES
                                         │   │
                                         ↓   └─────────────┐
                                  Check application       ↓
                                  version and connection  Can package build?
                                                          │
                                                     NO   │   YES
                                                      │   │
                                                      ↓   └───────────┐
                                                 Fix AL source/code   ↓
                                                               Can F5 publish?
                                                                    │
                                                               NO   │   YES
                                                                │   │
                                                                ↓   └──────→ Test extension
                                                         Check runtime,
                                                         permissions,
                                                         publishing errors
```

---

# Final Notes

The most important thing to remember from this setup is that there are several layers. Troubleshooting becomes much easier when you identify which layer is failing.

```text
Windows
  ↓
SQL Server
  ↓
Business Central Server
  ↓
Client Services / Developer Services
  ↓
Business Central environment
  ↓
Tenant
  ↓
Company
  ↓
AL Extension
  ↓
AL Object
```

For AL development, the critical path is:

```text
BC260 running
    ↓
Developer Services enabled
    ↓
Port 7049 available
    ↓
HTTP.sys reservations correct
    ↓
launch.json correct
    ↓
app.json compatible
    ↓
Symbols downloaded
    ↓
AL package succeeds
    ↓
F5 publish succeeds
    ↓
Extension appears in Business Central
```

Once this foundation is working, the next stage is learning AL itself: data types, variables, tables, records, pages, triggers, codeunits, extensions, permissions, and eventually company-specific functionality.
