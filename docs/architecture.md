# Volunteer Management — Architecture and workflow

## Process

1. A volunteer submits the public registration form.
2. Visualforce and Apex support processing into Salesforce Contact records.
3. A registered volunteer can register for an event; participation is recorded in the Volunteer Activities custom object.
4. An administrator creates events, reviews volunteer status and assigns work.
5. Event and venue information is communicated by email; the calendar gives administrators a view of scheduled activities.
6. Administrators track certificates and monitor activity through reports and dashboards.

## Logical data model

```mermaid
erDiagram
    CONTACT ||--o{ VOLUNTEER_ACTIVITY : participates
    EVENT ||--o{ VOLUNTEER_ACTIVITY : associated_with
    CONTACT ||--o{ CERTIFICATE_RECORD : issued_to
```

This is a conceptual model based on the documented workflow. Exact object API names, field definitions and relationship cardinalities require verification against original metadata before deployment.

## Security and testing

- Public signup should collect only necessary information and enforce input validation.
- Administrative activities should require authenticated Salesforce access and appropriate permissions.
- Use standard secure authentication for any restored volunteer sign-in. Do not email passwords.
- Verify signup, event registration, event assignment, notification behavior, reporting and invalid-input cases in a test org before deploying.
- Use only fictional records in a demonstration.

## Source and deployment status

The 2020 project report describes Apex, Visualforce and Lightning Components, and includes source-code excerpts and screenshots. This case study does not claim that a complete, deployable source package has been recovered. A future version can add sanitized, authorized source and metadata after validation.
