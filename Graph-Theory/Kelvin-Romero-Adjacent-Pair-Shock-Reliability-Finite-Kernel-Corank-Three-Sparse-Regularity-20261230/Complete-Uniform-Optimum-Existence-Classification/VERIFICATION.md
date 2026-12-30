# Verification: complete parameter classification

## Result and scope

The synthesis combines the exact same-model component theorems to exhaust all feasible n≥1, n−1≤m≤binom(n,2). Source Romero arXiv:2612.20479v1, Sections 4–5, Theorems 8 and 11 checked directly. All theta graphs are optimal in corank two, not only balanced theta graphs. Trivial orders one and two are handled directly. The related all-band almost-regularity theorem was already established in the companion series.

## Exact order-eight boundary

Both candidate graphs have 26 physical edges. A successful shock subset is counted iff its union of deleted edges leaves a connected graph. The supplied Python and independently constructed JavaScript certificates use the exact upper Möbius inversion identity derived in the manuscript, but independent mask initialization and adjacency enumeration implementations.

| Quantity | Matching deletion M | Adjacent deletion A |
|---|---:|---:|
| total shocks | 144 | 145 |
| physical deletion masks | 67,108,864 | 67,108,864 |
| connected deletion masks | 60,798,128 | 60,310,096 |
| degree of shock polynomial | 86 | 86 |
| leading coefficient | 8 | 30 |

The exact difference D=(1+q)Q_M−Q_A has degree 87, three initial zero coefficients (degrees 0,1,2), and 85 strictly positive coefficients. Independent Gray-code enumeration returned every grouped Möbius weight, every Q coefficient, and every D coefficient identical to the original Python integer calculation. The first positive coefficients are 90, 11373, 704528, 28742327; the last three are 29048, 686, 8. The independent implementation also reports 7,568,384 and 8,121,344 cut-mask writes including repeats, maximum transformed weights 3720 and 3600 respectively. These counts describe repeated checks of the same mathematical masks and are not added together.

The original exact checker was executed successfully, an independent replay passed, and a separately written Gray-code checker was executed successfully. Additional independent terminal reconstruction/code review confirmed the mathematical inversion, fixed-size types, coefficientwise positivity and the terminal comparison. The checkers use integer arithmetic in their decisions. No probability grid is used. To reproduce, run the Python checker with NumPy and Node.js checker separately, retaining enough memory for 2^26-entry arrays (several hundred MB). Compare the complete coefficient arrays to the included JSON artifacts.

## Coverage and independent reviews

A separate exact arithmetic ledger covers all 176 feasible pairs through order eleven. The symbolic high-order partition uses c≤3, f≤2, sparse c≥4, floor-three, broad capacity and dense bands. Fifteen moderate-order exceptions are addressed by explicit spanning-tree witnesses (14 strict exponent comparisons and one leading-coefficient comparison). Independent coverage review confirmed that no feasible pair is omitted; it also confirmed the terminal reconstruction. For n≥12, the degree bands cover all remaining sizes without computation.

The component certificates and analytic reviews are retained with their corresponding companion papers. Key finite checks include:
- Corank four: exact marked-kernel enumeration and independent physical-graph reconstruction, 4,759 marks and 857 signatures, with all-order stabilization.
- Order six, sizes 10 and 11: 4,368 labelled graphs, 4,362 connected, 150 equality cases exactly the asserted isomorphism orbits.
- Effective two-missing-edge reversal: exact weighted-forest comparisons at p=43/100 for n=9..18 and exact dyadic comparisons at p=1/2 for n=19..31; analytic tail for n≥32. These constitute separate theorem scopes.
- Order eight: exact mask certificates above.

The series distinguishes source prior, separate component proofs and this final synthesis. No external peer review or formal proof-assistant certification is asserted. No statement about independent-edge reliability, heterogeneous shock probabilities or arbitrary shock families follows from this classification.
