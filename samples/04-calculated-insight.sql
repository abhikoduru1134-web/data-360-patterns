-- ILLUSTRATIVE PATTERN ONLY — synthetic DMO names. Adapt to your org.
-- Purpose: calculated insight — engagement counts per unified individual (90-day window).
-- Grain: one row per unified individual. Run on RESOLVED identities only.

SELECT
    u.Id AS unified_individual_id,
    COUNT(e.Id) AS engagement_count_90d,
    MAX(e.EventDate__c) AS last_engagement_date,
    SUM(e.Amount__c) AS total_amount_90d
FROM ssot__UnifiedIndividual__dlm u
LEFT JOIN ssot__Engagement__dlm e
    ON e.UnifiedIndividualId__c = u.Id
    AND e.EventDate__c >= DATEADD(day, -90, CURRENT_DATE)
GROUP BY u.Id;
