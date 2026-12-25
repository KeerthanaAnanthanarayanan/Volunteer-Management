# Source provenance

- **recovered/**: edited excerpts from the 2020 MCA report, appendix A.1. Personal fields and password handling removed from the Visualforce excerpt; formatting and duplicate IDs cleaned up. The Aura excerpt is a generic Account example, not a recovered event module.
- **reference/**: newly authored Apex controller, test class and Visualforce page showing internal, authenticated Contact registration with user-mode DML. This is not original recovered code. No complete original controller, triggers, Aura JS, metadata, V4S package configuration or deployment bundle was available.

The reference code is illustrative and has not been compiled or tested in a Salesforce org. In an authorized sandbox, use a modern supported Apex API version (58+), add the relevant class/page metadata, grant only authorized users class/page access and Contact create/field permissions, and run Apex tests. Do not expose to guests. Real public signup requires separate security, consent, identity and abuse-prevention design. No credentials or original report included.
