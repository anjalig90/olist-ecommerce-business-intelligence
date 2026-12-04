# Analyst interview preparation

Practice answers using the repository and independently reproduce examples before claiming implementation experience.

## SQL and modeling

1. **What is the order grain?** One row per order_id.

2. **What is item grain?** Order ID and item sequence.

3. **What is payment grain?** Order ID and payment sequence.

4. **Why aggregate children first?** Prevent multiplicative joins.

5. **Why LEFT JOIN?** Preserve missing child records.

6. **What is a CTE?** Named query expression scoped to a statement.

7. **When use ROW_NUMBER?** Select one row with deterministic tie breakers.

8. **When use DENSE_RANK?** Rank tied values without gaps.

9. **Why use LAG?** Compare prior observed period.

10. **What is a calendar spine?** Continuous date series to expose gaps.

11. **How validate a join?** Compare grain counts and totals.

12. **Why index month and status?** Support equality filters on both columns.

## Business metrics

13. **What is GMV?** Sum of item prices, not corporate revenue.

14. **How many orders?** 99,441 historical orders.

15. **How many delivered?** 96,478.

16. **What is late rate?** Late flags among delivered orders with known dates.

17. **Why separate freight?** Shipping charges are distinct from item value.

18. **What is payment discrepancy?** Recorded payments minus item and freight totals; unresolved, not loss.

19. **What is repeat rate?** Share of observed delivered buyers with multiple delivered orders.

20. **Why use customer_unique_id?** Persistent buyer identifier.

21. **What is RFM?** Recency, frequency, monetary value.

22. **Why are RFM bins unequal?** Tied ranks, especially single purchases.

23. **What is cohort retention?** Active distinct buyers divided by initial cohort size.

24. **Why zero-fill?** Distinguish observed inactivity from unobserved future periods.

## Analytics and statistics

25. **What is basket support?** Pair orders divided by eligible orders.

26. **What is confidence?** Pair orders divided by antecedent orders.

27. **What is lift?** Confidence divided by consequent prevalence.

28. **Does lift prove causality?** No; validate recommendations experimentally.

29. **Why minimum support?** Reduce unstable rare-pair conclusions.

30. **Why seller minimum volume?** Avoid overinterpreting sparse estimates.

31. **Can seller late rate establish fault?** No; order-level outcome is shared across sellers.

32. **Why use median delivery duration?** Reduce sensitivity to extremes.

33. **How handle negative durations?** Flag and exclude from duration summaries.

34. **What is an IQR flag?** Value above Q3 plus 1.5 IQR; not fraud.

35. **What is MAE?** Mean absolute prediction error.

36. **How prevent forecast leakage?** Use only earlier observations.

37. **Why compare naive forecast?** Establish a simple baseline.

38. **Why not claim predictive CLV?** Historical GMV lacks future behavior and margin assumptions.

## Reporting and quality

39. **How reconcile ETL?** Compare source and fact totals, counts and keys.

40. **How handle nulls?** Preserve unknown values and document denominators.

41. **What is an orphan?** Child key lacking a parent.

42. **What is a star schema?** Facts connected to descriptive dimensions.

43. **Why single-direction filters?** Avoid ambiguous propagation.

44. **What is a DAX measure?** Context-dependent calculation.

45. **Why distinguish item and order measures?** Product filters can otherwise misstate order-level totals.

46. **What is drillthrough?** Navigate to context-specific detail.

47. **Are global cards filtered?** No; existing dashboard labels them unfiltered.

48. **What does CI prove?** Specified automated tests passed, not every possible runtime behavior.

49. **How reproduce benchmark?** Same query, parameters, repeated timings and equal results.

50. **Why report query plans?** Show whether index access replaces scanning.

## Experiment and stakeholder scenarios

51. **What is ITT?** Analyze by original assignment.

52. **What is randomization unit?** Persistent customer ID.

53. **What is a guardrail?** Metric monitored for adverse effects.

54. **How choose sample size?** Baseline, effect size, alpha and power.

55. **Was an experiment conducted?** No; design only.

56. **How present findings?** Lead with decision, evidence, limitation and next step.

57. **What if finance totals differ?** Reconcile grains and source coverage before escalation.

58. **What if stakeholders ask for profit?** Explain missing costs and commission data.

59. **What if a KPI drops?** Check data quality, denominator, seasonality and segments.

60. **What is the project limitation?** Historical observational dataset and incomplete business economics.

61. **What remains unvalidated?** Native PBIX and live browser screenshots.

62. **How describe personal contribution?** State only work independently reproduced and understood.
