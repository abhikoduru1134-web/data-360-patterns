-- ILLUSTRATIVE PATTERN ONLY — synthetic DMO names. Adapt to your org.
-- Purpose: reconcile row counts across ingest layers before activation.
-- Expected: source = DLO = DMO. Investigate any delta; never activate on mismatch.

SELECT 'source' AS layer, COUNT(*) AS row_count FROM synthetic_source_contacts
UNION ALL
SELECT 'dlo' AS layer, COUNT(*) FROM ssot__Contact__dlm
UNION ALL
SELECT 'dmo' AS layer, COUNT(*) FROM ssot__Individual__dlm;
