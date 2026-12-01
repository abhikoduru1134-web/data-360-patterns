# Calculated Insights — Metrics + Segmentation Attributes

## Pattern
Aggregated metrics (counts, sums, recency) and segmentation attributes computed over unified profiles for activation and analytics. Insights run on resolved identities only — never on raw source rows.

## Design checklist
- [ ] Grain stated in one sentence ("one row per unified individual per day")
- [ ] Lookback window + refresh cadence documented
- [ ] Null handling explicit (no activity = 0 vs null — pick and document)
- [ ] Spot-check: insight total vs source aggregate for a sample segment

## Sample
See `samples/04-calculated-insight.sql` (illustrative engagement aggregation).
