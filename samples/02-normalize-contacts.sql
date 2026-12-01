-- ILLUSTRATIVE PATTERN ONLY — synthetic DMO names. Adapt to your org.
-- Purpose: normalize contact fields BEFORE identity matching.
-- Rows failing validation should be quarantined with reason codes (not shown).

SELECT
    Id,
    LOWER(TRIM(Email__c)) AS email_normalized,
    LOWER(TRIM(REGEXP_REPLACE(Company__c, '[^A-Za-z0-9 ]', ' '))) AS company_normalized,
    UPPER(TRIM(City__c)) AS city_normalized,
    CASE WHEN Email__c LIKE '%@%.%' THEN 'VALID' ELSE 'QUARANTINE_BAD_EMAIL' END AS quality_flag
FROM ssot__Contact__dlm;
