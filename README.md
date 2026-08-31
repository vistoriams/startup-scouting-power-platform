# Startup Scouting Portfolio | Power Platform

An anonymized portfolio case showing how a fragmented startup scouting process can be transformed into a structured, searchable and scalable solution with Microsoft Power Platform.

> All organizations, records and values in this repository are fictional. This is a portfolio reconstruction and contains no client source files, credentials or confidential information.

## Business challenge

Innovation teams often track startups across spreadsheets, presentations and shared folders. This creates duplicated records, outdated information, limited interaction history and no reliable source of truth.

## Proposed solution

- Power Apps canvas application for browsing and maintaining the startup portfolio.
- SharePoint Lists for an accessible MVP, with a migration path to Dataverse.
- Power Automate flows for interaction updates, notifications and folder creation.
- Power BI layer for portfolio health, engagement and pipeline monitoring.

## Main capabilities

- Search and filter by country, technology domain, stage and status.
- Startup detail view with metadata, documents and interaction timeline.
- Controlled taxonomy and role-based administration.
- Automatic update of the last interaction date.
- Indicators for stale records and startups without recent engagement.

## Architecture

```mermaid
flowchart LR
    U[Innovation team] --> A[Power Apps]
    A --> S[SharePoint Lists]
    A --> D[Document Library]
    S --> F[Power Automate]
    S --> B[Power BI]
    F --> N[Notifications]
```

## Data model

The solution uses `Startups` as the master entity and connects it to interactions, contacts, documents and technology taxonomy. See [docs/data-model.md](docs/data-model.md).

## Repository structure

```text
data/       Synthetic startup records
docs/       Data model and design decisions
powerfx/    Reusable Power Fx examples
```

## Example KPIs

- Total active startups.
- Portfolio distribution by technology domain.
- Percentage updated in the last 30 days.
- Startups without interaction for more than 90 days.
- Average time from first contact to evaluation.

## Value delivered

The design reduces manual maintenance, improves data quality and converts a static repository into a decision-support tool for innovation teams.

## Skills demonstrated

`Power Apps` · `Power Automate` · `SharePoint` · `Dataverse` · `Power BI` · `Data Modeling` · `Business Analysis`

