# Identity Resolution — Match + Reconcile

## Pattern
Match rules (exact keys first, then fuzzy attributes) group source records into unified individuals; reconciliation rules pick surviving field values (e.g., most recent, most complete, source priority). Output: one unified profile per person with full lineage to source records.

## Match-rule order (strongest first)
1. Exact external ID / CRM ID (deterministic)
2. Exact normalized email + last name
3. Fuzzy name + address/city (review sampled merges manually before trusting at scale)

## Reconciliation choices to document per field
- Survivorship: most-recent vs source-priority vs most-complete — pick one per field, write it down.
- Conflict handling: keep all values in lineage even when one survives for activation.
- Unmerge path: every merge must be reversible by rule change + re-run; test unmerge on samples.

## Validation
Sample merged profiles weekly at launch: false-merge rate matters more than match rate. A wrong merge (two people → one profile) is worse than a missed merge. See `samples/03-identity-match-rate.sql`.
