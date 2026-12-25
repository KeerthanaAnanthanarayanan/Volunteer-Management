# Volunteer management workflow / V4S domain mapping

The original MCA report describes a custom Salesforce volunteer-management solution, not verified managed-package metadata. This table maps its concepts to a typical Volunteers for Salesforce (V4S) solution; it does not claim the package was installed.

| Stage | Documented original workflow | V4S-style conceptual mapping |
|---|---|---|
| Onboard | Signup via Visualforce/Apex; Contact record | Contact / volunteer profile |
| Organize | Administrator creates an event | Campaign / Volunteer Job |
| Schedule | Availability and activity registration | Volunteer Shift |
| Assign | Admin matches volunteers and assigns work | Volunteer Hours / volunteer assignment |
| Communicate | Email with event and venue | Confirmation / reminder automation |
| Close | Attendance and certificate tracking | Hours completion; certificate tracking as an extension |
| Measure | Reports and dashboards | Volunteer participation and hours reporting |

```mermaid
flowchart LR
  A[Volunteer profile] --> B[Event or job]
  B --> C[Shift registration]
  C --> D[Assignment]
  D --> E[Notification]
  E --> F[Attendance and certificate]
  F --> G[Reports]
```

The demo represents these stages in browser memory only, using fictional participants. No Salesforce org, package API, real email or live data is connected.
