# Logical data model

## Entities

### Startups

Master record containing the startup name, country, funding stage, technology domain, status, owner and last interaction date.

### Interactions

History of meetings, emails, demos and evaluations. Each interaction belongs to one startup.

### Contacts

People associated with each startup, including role and contact details.

### Technology taxonomy

Controlled domains and subdomains used for consistent classification and reporting.

### Documents

Index of files stored in SharePoint, linked to the corresponding startup.

## Relationships

```mermaid
erDiagram
    STARTUPS ||--o{ INTERACTIONS : has
    STARTUPS ||--o{ CONTACTS : has
    STARTUPS ||--o{ DOCUMENTS : contains
    TECHNOLOGY_TAXONOMY ||--o{ STARTUPS : classifies
```

## Design decisions

- A generated `StartupID` prevents ambiguity when names change.
- Taxonomy values are managed separately to avoid inconsistent free text.
- Interaction history is append-only for traceability.
- SharePoint supports the MVP; Dataverse is recommended for complex security, volume or relational growth.

