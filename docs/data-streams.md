# Data Streams — Ingest + Map

## Pattern
Create one stream per source object/feed. Declare: source, cadence (batch vs real-time/streaming), primary key, foreign keys, and DLO→DMO field mapping. Ingest CRM (e.g., Account/Contact/Opportunity-shaped data) and external feeds through the same mapping discipline so downstream transforms see one shape.

## Batch vs real-time — choose deliberately
| Need | Choose | Watch out |
|---|---|---|
| Nightly history, large volumes | Batch | Latency; schedule + reconciliation counts required |
| Event-driven updates (status changes) | Real-time / streaming | Ordering, duplicates — design for idempotent upsert by key |
| Mixed | Batch backfill + real-time delta | Same mapping for both paths or profiles diverge |

## Mapping checklist
- [ ] Primary key stable across reloads (never row number / load timestamp)
- [ ] Foreign keys to Account/Individual DMOs declared
- [ ] Timestamps normalized to UTC at ingest
- [ ] PII fields tagged; encryption/retention reviewed before first load
- [ ] Row-count reconciliation: source = DLO = DMO (investigate any delta before activation)

## Sample
See `samples/01-stream-reconciliation.sql` (illustrative counts query).
