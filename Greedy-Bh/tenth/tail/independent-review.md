# Independent review of the tenth greedy tail

**13 December 2026 · PASS for the stated scope.** I found no blocking defect in the sharp onset, digit formula, collision-cost dichotomy, least periods or decrease classification. My review used the deployed `Greedy-Bh/tenth/tail` directory. All 14 files matched my initial copy and the author's staging directory on the final comparison. The reviewed SHA-256 hashes for `proof.tex` and `cover.cpp` are respectively `d12757f1977238b8d2a21e2943c35e79451c80d9d2d568c0bcfb86fb5ee016f3` and `3a0726454d9549077df787a087953eb4448a97721dbf80d956b8c9926909b261`.

## Replay and dependencies

I replayed `python3 -B replay.py --jobs 4` in a private copy containing the preceding weights. Boundary, arithmetic, exclusion and coverage matched all stored transcripts. I checked the earlier diagonal and canonicity claims on page 3 of the ninth-term proof and compared the relevant ninth-term proof, calculator, old input tables, and earlier formula and check code against live main by Git blob ID. I use the prior through-nine results as inputs. This review does not independently reprove every preceding term.

## Independent reconstruction

Starting from the prior ninth-term program and the handwritten direction and model tables, I independently regenerated the kernel calculations, contacts, RHS vectors, inverses, slack minima, and witness points. In the column convention of the paper the kernel matrix itself has nine rows and eight columns. The extra square matrix is the one with the nine contact rows. The first eight rows of the direction matrix are triangular. The prior basis and the last digit column have the required successive minus-one pivots, so integer elimination proves the full kernel claim.

I used direct triangular enumeration with signed suffix budgets, SymPy rational inverses, and enumeration of all slack vectors at every possible residue, without the submitted minimizer. The determinants of the main contact systems in model order 0, 2, 3, 13, 1 were 12, 12, −12, 12, 30. The last rows agreed. I compared 1,321 slack vectors over all residues per ordinary model and 3,356 in model 1. All 57,000 target classes had integral digits, feasible inequalities, and the advertised digit bounds. The seven old diagonal bounds follow directly from the ninth-term proof. Its canonical remainder below the eighth weight gives the eighth bound.

A potential pitfall was the comparison of different translated digit vectors. At fixed total slack weight the last nonzero component of the difference after multiplication by the scaled inverse is a positive integer, and the remaining components have magnitude at most 1,508. The sum of the smaller weight ratios is below 1/5,000. At higher total slack weight the last coordinate gains at least the modulus, dominating the ratio error even for unbounded slack since its coefficient is only 26/5,000. Thus the argument compares actual weighted values, including noncanonical translated digits.

## Uniform exclusion and witnesses

I independently enumerated the *larger* first-pass envelope in (6) with the carry bound 45, without either reduction pass. For each included shift I checked the limiting cost and the chosen signed subset on the exact first order of each progression. The signed subset is bounded above by its corresponding cost regardless of future sign changes, and its excess has nonnegative slope.

| Models | Target shifts at multiplicities 1, 2, 3 | One-copy witness shifts |
|---|---|---|
| 0, 2, 3, 13 | 169, 58, 7 | 184 |
| 1 | 183, 77, 19 | not needed |

All **18,693,000** affine tests passed. The smallest integer excess was one. The carry bound follows by rearranging the norm inequality at 23,324. The target exceeds a quarter of the maximal sum, excluding multiplicities above three. I also reconstructed all 22,500 witness classes and checked their location by the independent minimum and maximum intercept bounds. Even the smallest of the four lower bounds on the ninth digit gap exceeded 16. This suffices to absorb the lower eight digits. The cover then gives the two-copy upper bound on these witnesses. The five classes in model 1 use only one copy and have a nonempty gap.

## Wrapped digits and coverage

I checked that the alternative translations in the checker are exactly those on page 4, with the same translation for all nine contact rows in a successful leaf. The signs come from the original limiting row while the finite vector uses its translated shift. The top coordinate remains nonnegative there. The direct negative active-row test is valid even without sign control, since a fixed signed subset already exceeds the budget. The ordinary cover handles possible negative top coordinates by charging the maximum of the multiplicity and the final carry. The positive-part ceiling includes zero, as required when the scaled correction tends to zero.

The real-box cuts retain the outward-rounded endpoint. They remove only points already covered by the current rule, since motion in the indicated coordinate alone saves the entire deficit and the opposite cost fits at its worst corner. Both children contain the split plane. A discarded rule cannot certify a point, and unresolved leaves fail closed. I found no overflow issue within the stated inputs.

I regenerated the matrix, direction, all 4,300 error rows and top intercept maxima from the independent calculations and reran a variant of the submitted C++ checker with **reversed tie priority** among longest sides. This tests a different subdivision while retaining the same underlying proof rules.

| Model | Boxes | Contact leaves | Nonzero translation leaves |
|---|---:|---:|---:|
| 0 | 5,153,745 | 11,415 | 1,494 |
| 2 | 5,167,371 | 12,125 | 1,532 |
| 3 | 5,635,637 | 4,865 | 0 |
| 13 | 8,300,097 | 165,946 | 51,352 |
| 1 | 4,723,533 | 4,359 | 0 |
| Total | 28,980,383 | 198,710 | 54,378 |

The unmodified checker closed its reported 28,664,791 boxes. The alternate run confirms that the wrapped-digit branch is exercised, especially in model 13.

## Periods, signs and onset

I sampled ten exact values on each reconstructed progression, recovered its degree-at-most-nine polynomial by Newton differences, and converted to powers of the order with common denominator dividing $9!\\,324000^9$. This gave both stated leading coefficients and their model assignments. For each degree zero through eight the translations by $324000/2$, $324000/3$, $324000/5$ fail already at residues 0, 1, 0 respectively. For degree nine the table repeats modulo 30 and the corresponding prime-removal witnesses are 0, 15, 1. Any other eventual polynomial period must preserve the coefficient table by comparison on the common refinement. This also handles proposed periods that do not divide 324,000.

On each of the 324,000 classes I expanded the adjacent difference in powers of $h-23324$. All its nonzero coefficients have one sign, and the constant is nonzero. I recovered 54,000 decreases and 54,000 increases of degree nine, and 144 decreases and 215,856 increases of degree eight. The exact sign table repeats with step 36,000. Dividing that step by 2, 3, 5 fails at residues 2,394, 2,394, 1,194 respectively. The five basic residues and all sixteen extra classes matched, giving density $6016/36000=188/1125$.

My independent signed recursion used only the residual positive and negative budgets and the next smaller weight to bound each trial coefficient. It checked every possible multiplicity at each of the twelve orders 23,322 through 23,333. Only the continued 23,323 point failed, with exactly the published one-copy vector and costs $P=21931$, $N=20334$ using the actual ninth weight. The common-refinement argument forces any purported earlier eventual formula to take this same forbidden value. Admissibility at 23,322 alone gives no minimality there. I also reproduced both earlier cost-three witnesses at 5 and 21 and excluded smaller multiplicities at those points.

The result settles the tail beginning at 23,324. The tenth values and the possibility of further cost-three skips throughout 172 through 23,323 are outside this proof. This is an internal adversarial review, with formal verification, external specialist review and priority questions still open.
