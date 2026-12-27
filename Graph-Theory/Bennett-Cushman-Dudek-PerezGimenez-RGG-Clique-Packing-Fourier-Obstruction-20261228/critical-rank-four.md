# High-dimensional critical rank obstruction: the t=d+5 boundary cannot have almost-perfect clique packing

Same-program companion to the sharp linear dimension bound, exact 10469 bytes SHA d195a9d9d4af613c9e02c7bc69bec33a773fbc7b44edf1ff1df6c6918eafe16c. Primary Bennett–Cushman–Dudek–Pérez-Giménez, *Almost-perfect packings and Tuza's conjecture in the random geometric graph*, arXiv:2606.09736v1, §6 Question 2, https://arxiv.org/abs/2606.09736. Their Theorem 4/Corollary 5 gives the upper dimension t−1 via regular simplex; the prior manuscript proves t−5≤d0loc(K_t)≤t−1 for t≥11. A new near-equality rigidity argument excludes the last borderline dimension d=t−5 for all sufficiently large t, improving the asymptotic finite gap by one. No claim about t=d+4 or exact minimal dimension. Two independent internal mathematical/source audits passed ([A](critical-audit-a.md), [B](critical-audit-b.md)); priority provisional. This is a strengthening of one named program, not a second named conjecture.

## 1. Deterministic sequential formulation

For each integer d≥1 let t=d+5, and consider a collection of t-point configurations in Euclidean d-space, each of diameter at most 1. Points may repeat; allowing this can only strengthen the claim. Each configuration contributes equal weight, and within each configuration choose a uniform ordered pair of distinct vertices. Let D be its squared distance and Y=d(1−D) its nonnegative deficit.

**Theorem.** No sequence d→∞ of such collections has deficit laws converging in distribution to an exponential variable of mean 2 with uniformly integrable squared deficits. Equivalently there is a positive obstruction to covering asymptotically all edges whose rescaled squared-length deficit has that limit with squared-moment uniform integrability. In the local Euclidean random geometric graph regime of the parent, for every sufficiently large d the clique K_(d+5) fails to have an almost-perfect edge packing. In fact there exist universal constants eta>0 and d_* such that for all fixed d≥d_*, every such packing covers at most 1−eta of the edges with high probability as n→∞ along any local shrinking radius sequence r_n→0, n²r_n^d→∞. The same holds on the unit torus for 0<r_n≤r0<1/3. No numerical eta or dimension cutoff is claimed.

Here the high-dimensional assertion takes fixed d then n→∞. No uniform simultaneous d,n statement is made without a uniform empirical edge law. The impossibility for configurations uses only the prescribed deficit limit and UI; it is deterministic, independent of random graph generation.

## 2. Near-equality of the Gram moment bound

For one configuration center its t point vectors, write G for their t×t positive semidefinite Gram matrix, q_i=G_ii, Q=tr G, and D_ij=q_i+q_j−2G_ij. The rank of G is at most d and G1=0. Define a and b as the means of D_ij and D_ij² over i≠j, and C=(1+1/d)(1−1/t). Direct expansion gives
 a=2Q/(t−1),
 b−Ca² = [2t sum_i (q_i−Q/t)² +4(tr G²−Q²/d)]/[t(t−1)] ≥0.       (1)
Here tr G² denotes tr(G²), not the square of the trace.

Select a configuration uniformly, independently followed by a uniform ordered distinct pair. Let A=E a and B=E b, expectation over configurations. The mean and second moment of deficit converge to 2 and 8 by assumption, so Var(Y)→4 and A→1. Since t=d+5,
 C−1=4/[d(d+5)],
 d²(B−CA²)=Var(Y)−d²(C−1)A²→0.                                (2)
Also exactly B−CA²=E(b−Ca²)+C Var(a); both terms are nonnegative. Equations (1)–(2) give
 d² Var(a)→0,
 E [ d²/t sum_i (q_i−Q/t)² ]→0.                               (3)
All expectations in the rest of the proof are over the uniform configuration, unless otherwise stated.

Now introduce the full symmetric matrix Y by Y_ij=d(1−D_ij) off diagonal, Y_ii=0. The matrix is entrywise nonnegative. Let J be the all-ones t×t matrix and P=I−J/t. Write r_i=(1/t)sum_j Y_ij and rbar=(1/t)sum_i r_i. Since G1=0,
 r_i=d[(t−1)/t−q_i−Q/t],
 rbar=[(t−1)/t]d(1−a), and r_i−rbar=−d(q_i−Q/t).             (4)
Thus E(rbar−2)²→0 and E(1/t)sum_i(r_i−2)²→0 by (3).
The identity Y−PYP has entries r_i+r_j−rbar. Consequently
 E ||Y−PYP−2J||_F²/t²→0.                                    (5)
All matrix norms below are Frobenius unless specified. The law of Y_ij for independent uniform i,j, now allowing equality, is a mixture of the distinct-pair deficit with weight 1−1/t and zero with weight 1/t. It too converges to Exp(mean 2) with squared-moment UI. Therefore
 E ||Y−2J||_F²/t²→4,
 E ||PYP||_F²/t²→4                                          (6)
by (5) and the triangle inequality in L² for joint configuration and pair.

## 3. Nullspace projection captures all centered deficit energy

The matrix identity D=J−I−Y/d implies
 PYP=2dG−dP.                                                (7)
The dimension of the nullspace of G inside 1^perp is at least t−1−d=4. Choose any four orthonormal vectors in that nullspace as columns of U, so K=UU^T is a rank-four orthogonal projection with K1=0. A deterministic choice exists, for example taking successive orthogonalized projections of standard basis vectors. For a finite collection no measurable-selection issue arises; for random collections the same first-independent-column rule is Borel.

Since GK=0 and PK=K, we have exactly tr((PYP)K)=−4d and ||K||_F²=4. It follows that
 ||PYP+dK||_F²=||PYP||_F²−4d².
Use (6), d/t→1, and nonnegativity to deduce
 E ||PYP+dK||_F²/t²→0.
Combining with (5),
 E ||Y−2J+dK||_F²/t²→0.                                     (8)
This includes all diagonal entries and does not assume small maximum leverage scores.

## 4. Compactness and second-moment preservation

For each chosen configuration define u_i=√d times the ith row of U in R⁴ and its empirical probability measure nu_d=(1/t)sum_i delta_(u_i). It satisfies
 int u dnu_d=0,
 M_d=int uu^T dnu_d=(d/t)I_4,
 int ||u||² dnu_d=4d/t≤4.                                    (9)
Thus every nu_d lies in the weakly compact set of Borel probability measures on R⁴ with second moment at most 4: tight by Markov and weakly closed by lower semicontinuity. Treat nu_d as a random measure under the uniform configuration. Its laws have a subsequence converging weakly on this compact metrizable set to a random probability measure nu. For every bounded continuous f(u,v), the map mu→int f d(mu tensor mu) is continuous for weak convergence of probability measures on R⁴, hence the law of two conditionally iid draws u,v from nu_d converges to that from nu.

For any fixed rational vector theta, V_theta(mu)=int (theta dot u)² dmu is nonnegative lower semicontinuous by truncation. The closed set V_theta≤||theta||² contains every nu_d by (9), so the limiting random measure lies in it almost surely. Intersect over countably many rational theta and use continuity in theta (finite second moments). We obtain
 0≤M=int uu^T dnu≤I_4 almost surely.                         (10)
At this stage moments might conceivably escape to infinity; we next rule that out. For two independent uniform indices i,j (including possible equality), set Z_d=u_i dot u_j=dK_ij. Equation (8) is exactly
 E |Z_d−(2−Y_ij)|²→0.
The family (2−Y_ij)² is uniformly integrable by the assumed squared-deficit UI. Since the squared L² error tends to zero, the family Z_d² is uniformly integrable as well; specifically E|Z_d²−(2−Y_ij)²|≤||Z_d−(2−Y_ij)||_2(||Z_d||_2+||2−Y_ij||_2)→0, and a sequence converging to zero in L¹ is UI, so the sum is UI. This argument handles rare large leverage and all diagonal pairs, which cannot simply be dropped in Z_d.

Consequently the weak convergence of pairs, by continuous mapping and UI, implies
 E [ int (u dot v)² dnu(u)dnu(v)] = lim E Z_d²
  = lim d²||K||_F²/t²=4.                                    (11)
The inner integral is tr(M²), by expanding the four coordinates and finite second moments. From (10), tr(M²)≤4 pointwise, so (11) forces equality almost surely and all four eigenvalues of M equal 1. Thus
 M=I_4 and int ||u||² dnu=4 almost surely.                   (12)

## 5. Nonnegative distances contradict the limiting covariance

Nonnegativity of Y_ij and (8) imply for every delta>0,
 P(Z_d>2+delta)≤delta^(-2) E|Z_d−(2−Y_ij)|²→0.
For the limiting pair of draws, Portmanteau for the open set u dot v>2+delta yields zero probability. Take countably many delta↓0. Hence almost surely in the random measure nu, for nu tensor nu almost every pair u,v we have u dot v≤2.

For any such probability measure, every point w of its closed support satisfies ||w||²≤2. Indeed if ||w||²>2, continuity of the dot product gives a ball around w whose every pair of points has dot product >2; the ball has positive nu mass, contradiction to the pair constraint. Since the support carries full measure in R⁴, int ||u||² dnu≤2, contradicting (12). The proposed sequence of collections cannot exist.

## 6. Transfer to local random geometric graphs and uniform positive coverage loss

For a fixed d, standard local edge LLNs from the parent apply to every bounded function of D=(edge length/r)². On the cube with r→0 the limiting edge deficit has the law Y_d=d(1−R_d²), with R_d radius of a uniform point of the unit d-ball; on the periodic torus this is exact at every radius r≤r0<1/3 before the LLN, and the clique admits consistent Euclidean lifts by the parent. Independent edge pairs have zero covariance, shared-endpoint products are bounded by O(r^(2d)), and individual variance by O(r^d), so n²r^d→∞ suffices for each fixed d. Since R_d^d is uniform on [0,1],
 P(Y_d>y)=(1−y/d)^(d/2) for 0≤y≤d,
 and zero for y>d.
The laws converge to exponential mean 2 and tails are uniformly bounded by exp(−y/2). In particular all fixed moments converge and squared deficits are UI uniformly d.

Suppose the asserted uniform positive missing fraction fails. Then for each j one can choose a fixed d_j≥j and an admissible local graph model/radius sequence with positive limiting (or limsup) probability of packing fraction ≥1−1/j. For each j choose n sufficiently large that on an event of probability tending to one the normalized complete edge deficit law is within 1/j for bounded-Lipschitz distance to the exact limiting Y_(d_j) law, and its fourth moment is within 1/j of that law. Such choices are valid because for fixed d_j deficits are bounded in [0,d_j]; weak empirical convergence in probability follows from the LLN for finite test nets on that compact interval. Choose n large along the subsequence where the packing event has probability bounded below by some positive number depending on j; ensure the law event fails with smaller probability. Select a deterministic realization in their intersection and an edge-disjoint packing achieving the claimed fraction. The complete edge law converges weakly to Exp(mean2) along j and has uniformly bounded fourth moments. Removing at most 1/j of the edges changes the normalized law by total variation at most 1/j, and its fourth moment remains bounded by the whole-law fourth moment divided by 1−1/j. Since every clique contributes the same number of distinct edges, selecting a uniform packed clique and ordered distinct pair gives precisely the normalized covered edge law. Rescale by r and lift to Euclidean space. The resulting finite collections violate Theorem 1.

Thus there are eta>0 and d_* so that all fixed d≥d_* have the claimed uniform gap whp as n grows. In particular for all sufficiently large t the parent dimension lower d≥t−5 can be raised to d≥t−4, with same upper t−1 and same local scope. This strengthens the parent at the one remaining integer boundary; no proof is claimed beyond it. The new mechanism is the rank-four nullspace kernel, second-moment-preserving compactness via pair-product UI, and positivity obstruction, not a new application of Fourier asymptotics.

## 7. Priority and verification

Primary source and direct repo gates as in parent. Additional query for clique-packing dimension rank/fourth-moment and Gram deficit did not return a matching result (source arXiv:2606.09736 and unrelated combinatorial clique packing only). Priority provisional; no claim to settle exact dimension within the remaining three dimensions, no simultaneous growing-d graph LLN claim, and no claim that an explicit positive eta was computed. Independent audit should check (1) exact coefficients, all diagonal conversions, matrix square identities, UI despite potential exceptional leverage rows, conditional product continuity, support dot constraint, and the quantifier-negation transfer including varying d and model choices. No public editing.
