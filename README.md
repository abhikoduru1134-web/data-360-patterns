# Data 360 Patterns

![Data Cloud](https://img.shields.io/badge/Data%20Cloud-00A1E0?logo=salesforce&logoColor=white) ![Data 360](https://img.shields.io/badge/Data%20360-0176D3) ![SQL](https://img.shields.io/badge/SQL-336791)

Notes and sample queries for Data Cloud (Data 360): data streams, transformations, identity resolution, calculated insights, and zero-copy federation. Table and field names are examples (`ssot__*`) — adapt them to your org.

## Problem
Customer data arrives from CRM and external systems in different shapes, cadences, and quality levels. Without explicit stream, transform, identity, and insight patterns, teams build one-off extracts that can't be activated, audited, or trusted. This repo captures the repeatable patterns behind a unified customer profile.

## Architecture (pattern flow)
```
Sources (CRM + external, batch + real-time)
  → Data Streams (ingest + map to DMO)
  → Transformations (cleanse / normalize / enrich)
  → Identity Resolution (match → unified individual)
  → Calculated Insights (aggregate metrics + segmentation attributes)
  → Activation / Analytics (segments, CRMA, Agentforce grounding)
Zero-copy federation: query external data in place where replication is unnecessary.
```

```mermaid
flowchart TD
    A[CRM and external sources] --> B[Data Streams]
    B --> C[Transformations]
    C --> D[Identity Resolution]
    D --> E[Unified profile]
    E --> F[Calculated Insights]
    F --> G[Segments and activation]
```

## Contents
| Doc | Pattern |
|---|---|
| [docs/data-streams.md](docs/data-streams.md) | Batch vs real-time ingestion, DLO→DMO mapping, keys |
| [docs/transformations.md](docs/transformations.md) | Cleanse/normalize/enrich before activation |
| [docs/identity-resolution.md](docs/identity-resolution.md) | Match rules, reconciliation, unified profiles |
| [docs/calculated-insights.md](docs/calculated-insights.md) | Aggregated metrics + segmentation attributes |
| [docs/zero-copy-federation.md](docs/zero-copy-federation.md) | Query in place, when to replicate instead |

Sample queries in [samples/](samples/) are **example SQL/SOQL** against sample DMO names. Adapt table/field names to your org's Data 360 schema before use. Data 360 SQL dialect details vary by release — validate in Query Editor.

## Decisions
- **Map early, transform explicitly:** DLO→DMO mapping at ingest; cleansing as named transformation steps (auditable, replayable), never hidden in activation queries.
- **Identity before insights:** calculated insights on unresolved identities double-count people. Resolve first, aggregate second.
- **Zero-copy where freshness > ownership:** federate for large, fast-changing external data; replicate when you need history, joins at scale, or offline activation. See decision table in the federation doc.
- **Keys everywhere:** every stream declares primary + foreign keys up front; identity rules reference keys, not free-text matching alone.

## How to use
This is a docs repo — nothing to deploy. Read in flow order (streams → transformations → identity → insights), then adapt samples in your Data 360 org's Query Editor against your DMOs. Pair with Trailhead Data 360 trails for hands-on labs.

## Test notes
No Apex tests (no code). Validate patterns by: (1) stream row-count reconciliation (source vs DLO vs DMO), (2) identity match-rate sampling with manual review of merged profiles, (3) insight spot-checks against source aggregates. Record expected vs actual counts before activation — never activate on unreconciled data.

