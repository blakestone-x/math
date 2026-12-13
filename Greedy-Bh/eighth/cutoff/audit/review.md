# Independent referee review of all decreases in the eighth greedy term

12 December 2026 · Internal AI-assisted mathematical review

**PASS. No blocking defect found.** The claims have distinct meanings. The continued polynomial value is admissible at every order from 146. The signs agree forever with the periodic rule from 3,209. The value agrees forever with the continued polynomial from 4,124. The argument uses the earlier fifth through seventh formulas and the two earlier eighth-term packages. I checked their interfaces and replayed the eighth-term prefix and tail. This review does not supply an independent proof of every antecedent theorem.

## Collision and admissibility

Cancellation gives $mx=w\cdot D$, $P(D)\le h$, $N(D)\le h-m$ for a forbidden candidate above $W=w_7$. The earlier terms form a $B_h$ set, so $m=0$ cannot obstruct appending $x$. Padding by zero gives the converse. The signed criterion is consistent with [O’Bryant, Lemma 4, equation (2)](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=3). [Nathanson and O’Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3) pose the strict increase question.

I challenged the carry bound before a coefficient is final. The upper six rows of the slope matrix are triangular with positive diagonal. The inverse maximum row sum and the error matrix bound yield a valid uniform bound, since $R\lVert E\rVert/H<1$ on every progression. The largest published bound $8473365/288319$ occurs at $H=151$ and is below 30. Thus padding a provisional coefficient by 100 is safe. The descending search tests subsets of finalized coordinates only. When complete, the largest and smallest subset sums are precisely $P(D)$ and $-N(D)$. The forward differences also ensure $3F>hW$, so searching only one and two copies here is justified.

A second check adapted the previous referee's signed-interval program to the 600 bases from 146 through 745. It bounds each carry by $a_i+b_i\max_j|z_j|$ recursively, using both endpoint ratios for each affine coefficient divided by $h$. The worst bound $\max_i a_i/(1-\max_i b_i)$ is $2490203943525848053/120220798547397420<21$. I used the wider interval $[-32,32]$ and split the feasible order range by signs of finalized coefficients. The one- and two-copy searches visited 46,972 and 14,174 nodes with no collision. At 145 the supplied coefficient vector has positive mass 127 and negative mass 143, within the two budgets, and dot product $39\,306\,115\,113\,441$. The threshold 146 is exact.

## Gap coverage

The main risk is rejecting a whole box on the basis of a shift valid only for some orders, some top digits or some sign choices. I checked the following points in the C++ implementation.

- The scaled interval endpoints round outward even for negative shifts. The two remaining budgets use separate batch minima, so each sufficient test holds at every order. The top digit satisfies $q\ge1$ and $z_6\le m$. Thus $mq-z_6$ is nonnegative. Its largest cost occurs at the greatest allowed $q$.
- Shared subdivisions are closed at both ends. The transferred integer boxes use a ceiling on the left and a floor on the right. Empty intersections are discarded. Later integer bisections are disjoint and exhaustive. Pruning only removes trial shifts. It cannot by itself close a box.
- The local minimum is invoked only for current cap at most $F$. Every selected contact is checked for the required strict lower-coordinate signs and for its inactive budget. Its top sign is nonnegative, including zero. A survivor of these contacts would satisfy every active inequality. Translation by the slope digit vector is a bijection of the integer feasible sets preserving lexicographic order. The earlier minimum is over all integer vectors, so this reasoning applies below order 15,000 as soon as canonicity holds. The input builder checks canonicity at each order separately. The original tail coverage estimate is never extrapolated downward.
- If $F$ fails, the provisional cap $F+3W$ is replaced by a genuinely admissible point strictly below it before accepting the row. Updating the cap cannot hide a smaller admissible point. Singleton tests check all possible multiplicities until success, and a rejection using more than two copies aborts. A shift that settles the current top digit also settles all smaller positive digits. Every canonical expansion in the final skipped range is accounted for.
- Integer products for transferred corners stay below $38\,400(15\,000)+38\,400$. The scaled shift magnitude is at most $120(1+1/96)38\,400+1$. Shift sums fit signed 32-bit arithmetic, and the scaling products and node counts use wider types. The recursion needs at most $6\lceil\log_2(15\,000)\rceil=84$ integer splits, so the two stack entries addressed at a node fit the 100 slots. Magnitudes involving weights fit signed 128-bit arithmetic.

## Independent numerical checks

I rebuilt the skipped-interval checker from the old prefix package with signed 128-bit values. It uses nearest-integer digits and dot-product-zero identities, without the finite bridge's batch boxes, active inequalities or relation matrices. For each row I asked it to reject the whole skipped interval with at most two copies.

| Order | Balanced-digit boxes |
|---:|---:|
| 96 | 275,545 |
| 145 | 382,855 |
| 146 | 482,691 |
| 3,208 | 1,055,265 |
| 3,209 | 1,156,373 |
| 4,123 | 1,371,351 |
| 4,124 | 907,125 |
| 14,999 | 1,491,111 |

All eight checks passed over 7,122,316 boxes. I also wrote a separate point checker. At each coefficient it splits the two signs and debits the selected multiplicity before bounding the residual by the next weight. It confirmed all 14,904 accepted points and all 14,904 skipped witnesses requiring two copies. It also confirmed the admissibility of every exceptional formula target from 146 through 14,999, including the overshoot of $96\,381\,888\,264\,065$ at 4,123. The polynomial and finite prefix for the seven previous weights agree throughout 92 through 246.

## Thresholds and progressions

I independently read the ordinary coefficient and exception tables, recovered the starts from the first observed decrease in each occupied class, and checked disjointness by pairwise greatest common divisors. The starts are

- step 30 from 94, 104, 110, 120, 130
- step 300 from 2203, 2323, 2488, 2509, 2653, 2723, 2773, 2938, 3058, 3173, 3508.

There are no ties. The six hundred polynomial step differences have the required signs to infinity by forward differences and the least cyclic sign period is 300. The last disagreement between signs 300 apart is at 3,208, an increase of $41\,154\,633\,510\,339\,100\,424$. This also prevents any periodic description from starting earlier, by shifting forward by a common multiple of a proposed period and 300. The 1,735 exceptions have the initial-segment property in each residue and end at 4,123. Polynomial identity on a common subprogression prevents any other quasipolynomial from starting earlier.

The only orders at which one copy suffices throughout the skipped interval are the 27 prefix orders
$1,2,3,4,6,7,11,12,14,24,25,26,27,28,30,34,35,38,39,40,46,48,52,54,58,59,79$.
The prefix replay verified all 95 terms and its 68 two-copy witnesses. The tail replay regenerated the 600 polynomials using 215,748 slack vectors, closed 3,344,251 boxes and reproduced all three rigorous exclusions. Those runs include their own exact comparisons with the stored outputs.

## Reproducibility

The full finite bridge replay with five workers completed all 35 batches. The output agreed byte for byte with the concatenation of the two supplied transcripts. The run visited 11,754,273 shared boxes, transferred 508,912 unresolved boxes, visited 2,076,164,998 individual boxes, closed 11,711,953 by the local lemma and made 20,852 fallback point tests. The 112 sign exceptions are all premature decrease predictions by the eventual rule.

I used the formula tables and programs from [the pinned revision](https://github.com/blakestone-x/math/tree/2d52623abd2a3bfc2bba0e407db95201aa808ddd/Greedy-Bh). I checked blob identities, including the sixth and seventh digit and polynomial tables, the eighth prefix table and the tail's basis, digit, contact and exclusion code. This is a computer-assisted internal review. External mathematical review and formal verification remain outstanding.
