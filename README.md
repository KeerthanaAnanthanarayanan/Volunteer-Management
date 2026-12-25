# Volunteer Management | Salesforce

A Salesforce-based volunteer coordination project by **Keerthana Ananthanarayanan**, completed during the MCA program at Sona College of Technology (2020).

[Interactive demo](https://keerthanaananthanarayanan.github.io/Volunteer-Management/) · [Architecture](docs/architecture.md) · [Original screenshots](docs/screenshots/README.md) · [V4S workflow mapping](docs/v4s-workflow.md) · [Code provenance](source/README.md)

## Business problem and solution

The project centralizes volunteer onboarding, activity registrations, event assignments, notifications, certificate tracking and administrative reporting for nonprofit volunteer coordination.

| Module | Documented solution |
|---|---|
| Onboarding | Visualforce signup with Apex; volunteer details stored in Contact records |
| Event registration | Registered volunteers apply for activities |
| Activity tracking | Custom Volunteer Activities object |
| Administration | Lightning Components for event creation and calendar tracking |
| Assignment | Admin assigns work and sends event and venue information by email |
| Certificates | Track certificates issued to volunteers and interns |
| Reports | Salesforce reports and dashboards |

## Architecture

```mermaid
flowchart LR
    V[Volunteer] --> S[Visualforce signup and Apex]
    S --> C[Contact]
    C --> R[Volunteer activity registration]
    R --> A[Admin event and assignment]
    A --> N[Email notification]
    A --> T[Certificate tracking]
    R --> D[Reports and dashboards]
```

## My contributions and technology

- Volunteer signup and registration experience with Visualforce and Apex.
- Volunteer records, activity tracking and administrative event management.
- Salesforce Lightning Components, Apex triggers and classes, Contact and custom objects, notifications, calendar, reports and dashboards.
- Implementation and testing documentation in the original MCA report.

The project aligns with the Volunteers for Salesforce (V4S) domain; the installed managed-package configuration has not been verified.

## Evidence and interactive demonstration

| Asset | Description |
|---|---|
| [Historical screenshots](docs/screenshots/README.md) | Selected original blank-form images, sanitized |
| [Recovered Visualforce and Aura excerpts](source/recovered/) | From the report appendix; controller dependencies not recovered |
| [New reference Apex and Visualforce](source/reference/) | Illustrative internal-user Contact registration and Apex test class, not original code |
| [Interactive demo](https://keerthanaananthanarayanan.github.io/Volunteer-Management/) | Fictional onboarding, event capacity, registration, assignment, completion, certificate issuance and simulated notifications |

Run locally by opening `index.html` in a browser. Run the workflow unit tests with `node tests/model.test.js`.

## Scope and privacy

The original full Salesforce metadata, Apex controllers and triggers are not available. The new reference Apex has not been compiled or deployed in Salesforce. The demo is a separate browser-only recreation with fictional records, no live data, no login, no Salesforce connection, and no email transmission. No original report, real volunteer records, confidential documents or credentials are included.
