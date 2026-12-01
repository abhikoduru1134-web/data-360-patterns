# Data 360 Patterns

Documentation + sample queries for Salesforce Data Cloud (Data 360) patterns: data streams, transformations, identity resolution, calculated insights, and zero-copy federation. **Patterns only — no org data, no production schemas, no customer records.** All table/field names are illustrative (`ssot__*` / `synthetic_*`).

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

## Contents
| Doc | Pattern |
|---|---|
| [docs/data-streams.md](docs/data-streams.md) | Batch vs real-time ingestion, DLO→DMO mapping, keys |
| [docs/transformations.md](docs/transformations.md) | Cleanse/normalize/enrich before activation |
| [docs/identity-resolution.md](docs/identity-resolution.md) | Match rules, reconciliation, unified profiles |
| [docs/calculated-insights.md](docs/calculated-insights.md) | Aggregated metrics + segmentation attributes |
| [docs/zero-copy-federation.md](docs/zero-copy-federation.md) | Query in place, when to replicate instead |

Sample queries in [samples/](samples/) are **illustrative SQL/SOQL** against synthetic DMO names. Adapt table/field names to your org's Data 360 schema before use. Data 360 SQL dialect details vary by release — validate in Query Editor.

## Decisions
- **Map early, transform explicitly:** DLO→DMO mapping at ingest; cleansing as named transformation steps (auditable, replayable), never hidden in activation queries.
- **Identity before insights:** calculated insights on unresolved identities double-count people. Resolve first, aggregate second.
- **Zero-copy where freshness > ownership:** federate for large, fast-changing external data; replicate when you need history, joins at scale, or offline activation. See decision table in the federation doc.
- **Keys everywhere:** every stream declares primary + foreign keys up front; identity rules reference keys, not free-text matching alone.

## How to use
This is a docs repo — nothing to deploy. Read in flow order (streams → transformations → identity → insights), then adapt samples in your Data 360 org's Query Editor against your DMOs. Pair with Trailhead Data 360 trails for hands-on labs.

## Test notes
No Apex tests (no code). Validate patterns by: (1) stream row-count reconciliation (source vs DLO vs DMO), (2) identity match-rate sampling with manual review of merged profiles, (3) insight spot-checks against source aggregates. Record expected vs actual counts before activation — never activate on unreconciled data.

## Resume patterns shown
Data 360 data streams (batch + real-time, CRM + external) · Data transformations (cleanse/normalize/enrich) · Identity resolution + reconciliation to unified profiles · Calculated insights for activation/analytics · Zero-copy federation to query external data in place. CRM data model/security context (custom objects, sharing, FLS) informs the DMO design notes.
