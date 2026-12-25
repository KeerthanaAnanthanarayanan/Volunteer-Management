# Volunteer Management | Salesforce

A Salesforce-based volunteer coordination project by **Keerthana Ananthanarayanan**, completed as part of an MCA project at Sona College of Technology in 2020.

## Overview

An end-to-end solution for nonprofit volunteer management, designed to centralize volunteer registration, event participation, job assignments and administrative tracking.

## Project highlights

| Module | Purpose |
|---|---|
| Volunteer onboarding | Website signup using Visualforce and Apex; volunteer details stored in Contact records |
| Event registration | Registered volunteers can sign in and apply for volunteer activities |
| Volunteer activities | Custom object stores participation and registration details |
| Event administration | Lightning Components support event creation and calendar tracking |
| Assignment and notifications | Admins assign work based on volunteer status and send event and venue information by email |
| Certificate tracking | Track certificates issued to volunteers and interns |
| Reporting | Salesforce reports and dashboards support administrative oversight |

## Architecture

```mermaid
flowchart TD
    V[Volunteer] --> S[Website signup]
    S --> VF[Visualforce and Apex]
    VF --> C[Salesforce Contact]
    C --> R[Event registration]
    R --> VA[Volunteer Activities]
    A[Administrator] --> L[Lightning event management]
    VA --> L
    L --> E[Assignment and event calendar]
    E --> N[Email notification]
    VA --> T[Certificate tracking]
    C --> D[Reports and dashboards]
    VA --> D
```

## Salesforce technologies

- Salesforce Platform / Force.com
- Volunteer management (Volunteers for Salesforce / V4S domain)
- Visualforce Pages and Apex classes
- Apex triggers
- Lightning Components
- Standard Contact and custom Volunteer Activities objects
- Salesforce email notifications, calendar, reports and dashboards

## My contributions

- Developed the volunteer signup and registration experience using Salesforce technologies.
- Implemented and documented volunteer records, activity tracking and administrative event management.
- Worked with Apex, Visualforce, and Lightning Components to support the volunteer management process.
- Documented the system design, testing approach and project modules in the original MCA report.

## Repository status

This repository is a **documentation-first portfolio case study** based on the original project report. The original deployable metadata and complete source code have not yet been recovered or validated for this repository. The architecture depicts the documented solution, rather than a newly deployed system.

See [Architecture](docs/architecture.md) for additional details.

## Privacy

No volunteer contact details, authentication data, client records or confidential documents are included. A future demo should use synthetic volunteer records and secure authentication and access controls.
