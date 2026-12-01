-- ILLUSTRATIVE PATTERN ONLY — synthetic federated table. Adapt to your org.
-- Purpose: zero-copy federation — join unified profiles to external data in place.
-- No replication: external rows stay in the source system. Keys must be stable.

SELECT
    u.Id AS unified_individual_id,
    u.Email__c,
    x.ExternalStatus__c,
    x.LastUpdated__c
FROM ssot__UnifiedIndividual__dlm u
INNER JOIN synthetic_external_accounts x
    ON x.External_Id__c = u.External_Id__c
WHERE x.LastUpdated__c >= DATEADD(day, -7, CURRENT_DATE)
LIMIT 1000;
