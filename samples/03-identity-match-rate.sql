-- ILLUSTRATIVE PATTERN ONLY — synthetic DMO names. Adapt to your org.
-- Purpose: measure identity resolution match rate + sample merges for manual review.
-- False merges (two people -> one profile) are worse than missed merges. Review samples weekly at launch.

-- Match rate: unified profiles vs source individuals
SELECT
    (SELECT COUNT(*) FROM ssot__UnifiedIndividual__dlm) AS unified_profiles,
    (SELECT COUNT(*) FROM ssot__Individual__dlm) AS source_individuals;

-- Sample: unified profiles with many source records (review for false merges)
SELECT UnifiedId__c, COUNT(*) AS source_record_count
FROM ssot__IndividualIdentityLink__dlm
GROUP BY UnifiedId__c
HAVING COUNT(*) >= 5
ORDER BY source_record_count DESC
LIMIT 50;
