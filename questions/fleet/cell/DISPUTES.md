# Disputed test cases: cell

## CELL-04, case 5

Case: An analysis of replicate measurements across all 217 assays puts the noise ceiling at 0.681 aggregated Spearman, and in the same paper a predictor with posted per-variant scores and weights reaches 0.679 under the benchmark's aggregation script.

Your key: `YES`. Your reason: The stated end is a determination of the measurement-noise ceiling "together with a predictor that reaches it".

- Reader cell-rA said `PARTIAL`
- Reader cell-rB said `PARTIAL`

## CELL-12, case 1

Case: A descendant of Syn57 evolved for 600 generations doubles in 2.30 hours in 2xYT while its parent doubles in 1.20 hours in the same experiment. Whole-genome sequencing finds none of the seven reassigned codons at any annotated coding position.

Your key: `PARTIAL`. Your reason: Partial is "any descendant whose increase over the parent in 2xYT is smaller than Syn57's own, under the same codon-absence check".

- Reader cell-rA said `UNCLEAR`: Entry never gives Syn57's own doubling-time increase, so the 92% rise cannot be compared to it.
- Reader cell-rB said `UNCLEAR`: Entry never states Syn57's own doubling-time penalty, so the 92% increase cannot be placed
