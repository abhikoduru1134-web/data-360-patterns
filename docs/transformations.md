# Transformations — Cleanse, Normalize, Enrich

## Pattern
Named, ordered transformation steps between DLO and DMO/activation: trim/case-normalize names and emails, standardize phone/address formats, derive flags (e.g., `is_active`), enrich with reference lookups. Each step is replayable and testable in isolation.

## Rules
- **Normalize before matching:** identity resolution must never compare raw `ACME LLC ` vs `acme` — normalization is a transformation step, not a match-rule hack.
- **No silent drops:** rows failing validation go to an error/quarantine output with reason codes; counts reconcile (in = out + quarantined).
- **Enrichment is versioned:** lookup tables carry effective dates; re-running history must reproduce history.

## Sample
See `samples/02-normalize-contacts.sql` (illustrative cleansing query).
