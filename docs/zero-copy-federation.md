# Zero-Copy Federation — Query in Place

## Pattern
Query external source data in place (federated) without replicating it into Data 360, reducing data movement and latency for large or fast-changing datasets. Federated objects still need keys and mappings so they join cleanly to DMOs/unified profiles.

## Federate vs replicate — decision table
| Factor | Federate (zero-copy) | Replicate (ingest) |
|---|---|---|
| Freshness need | Real-time / near-real-time | Batch history is fine |
| Volume | Very large, query subsets | Manageable, full history needed |
| Joins/activation | Ad-hoc joins, analytics | Heavy segmentation, offline activation |
| Governance | Data must stay in source system | Copy permitted with retention controls |

## Watch-outs
- Query performance depends on the source system — test worst-case joins before committing activation SLAs.
- Schema drift in the source breaks federated queries silently; add contract checks (column presence/types) to release validation.
- Identity resolution over federated data still needs stable keys — federation does not fix bad keys.

## Sample
See `samples/05-zero-copy-join.sql` (illustrative federated join).
