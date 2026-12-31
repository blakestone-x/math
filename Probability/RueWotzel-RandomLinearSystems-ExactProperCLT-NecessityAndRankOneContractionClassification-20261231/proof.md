# Exact necessity for proper-solution normality, a rank-one mixture criterion and a counterexample to the general converse

Primary: Juanjo Rué and Maximilian Wötzel, *Normal limiting distributions for systems of linear equations in random sets*, Linear Algebra and its Applications 649 (2022), 122–151, DOI10.1016/j.laa.2022.05.003, arXiv:2111.03526v2, https://arxiv.org/pdf/2111.03526 . Their Theorem 4 gives sufficient conditions for a central limit theorem for proper (all coordinates distinct) solutions, and Theorem 18 gives sufficient conditions for mixtures of contraction types. Section 4 (Concluding remarks, preprint p22) explicitly asks for the converse; the authors already explain the converse for their strictly balanced homogeneous Theorem 7 using earlier threshold laws, and identify the proper non-strictly-balanced case as unresolved. We prove the missing converse for **all proper solutions** under their original assumptions by a projection/positive-atom argument without their suggested high-moment route. We show that the converse to Theorem 18 is **false**, and give a sharp necessary-and-sufficient criterion for every rank-one mixture whose selected contracted coefficients are all nonzero. We also exhibit a precise zero-column variance-leakage counterexample explaining why the proper threshold alone does not suffice for general mixtures. Source sufficient normality, Harris positive association and the earlier threshold theory are antecedents, not novelty claims.

## 1. Setup and exact theorem for proper counts

For n→∞ let [n]_p be the random subset of {1,...,n} with independent inclusion probability p=p(n). Let A∈Z^(r×m), m>r>0, b∈Z^r. Exactly as their Definitions1–3, A is positive if Ax=0 has an all-strictly-positive integer solution and no equality x_i=x_j is forced throughout its integer kernel; it is abundant if rank(A)>0 and deleting at most two columns preserves its rank. Assume A is positive and abundant and Ax=b has an integer solution. These are the exact source Theorem4 hypotheses. The rank can be smaller than r; write R=rank(A). Let X_n be the number of ordered proper solutions of Ax=b in [n]_p^m. Let
       r_Q=rank(A)−rank(A_(complement Q)),
       c(A)=max_(∅≠Q⊆[m]) |Q|/(|Q|−r_Q),
exactly their Definition3, where A_Q retains columns in Q. As in the source, assume the normalized variable is defined (positive finite variance); whenever variance zero occurs on a subsequence, normal convergence there is not meaningful, and an extended deterministic convention cannot converge to a standard normal.

**Theorem A.** Under these assumptions,
       (X_n−EX_n)/sqrt(Var X_n) ⇒ N(0,1)
holds if and only if
       n(1−p)→∞ and n p^(c(A))→∞.                       (1)

Sufficiency is the source's Theorem4; we add necessity. This settles the authors' explicit remaining proper-solution converse even when the matrix is not strictly balanced, and for fixed inhomogeneous b. We do not claim a threshold limit law at finite positive np^c, which the authors suggested as one more elaborate possible route. Only a uniform atom is needed to exclude normality.

### Positive-atom lemma

Suppose along an infinite subsequence a real random variable Z_n has an atom of mass at least δ>0 at some deterministic location z_n (which may vary). Then Z_n cannot converge in distribution to a non-atomic real law along that subsequence. Indeed if it did, convergence implies tightness. The locations must therefore be bounded along a further subsequence: otherwise the escaping atoms violate tightness. Extract a convergent subsequence z_n→z. For every ε>0 the closed interval [z−ε,z+ε] eventually contains z_n. Portmanteau implies that the limit law gives this interval probability at least δ. Let ε↓0 to find an atom of mass at least δ, a contradiction. We apply the lemma to standardized counts; a deterministic value of the raw count with positive probability produces precisely such an atom regardless of mean and variance scales.

### Necessity of the upper-density condition

If n(1−p) does not tend to infinity, pass to a subsequence n(1−p)≤C for fixed finite C. Then p→1 and Pr([n]_p=[n])=p^n≥exp(−2C) for all sufficiently large n, by log(1−x)≥−2x for x∈[0,1/2]. On this event X_n equals the deterministic full-interval count. The positive-atom lemma excludes a limiting standard normal. This argument, which also works for every contraction mixture, uses the source's basic missing-points interpretation but avoids any unsupported claim of variance-scale concentration in a regime where the number of missing points can have a nondegenerate Poisson limit.

### Necessity of the lower-density condition: projections and Harris

Choose a nonempty column set Q attaining c(A), and put q=|Q| and s=q−r_Q. The projection onto Q-coordinates of the rational affine solution space Ax=b has dimension exactly s: quotient the ambient equation space Q^r by the image of the linear map A_(complement Q). A vector z of Q-coordinates admits a real (equivalently rational for rational z) extension to Ax=b exactly if its image under the quotient map applied to A_Q equals the quotient image of b. This linear constraint system on z has rank r_Q because the combined columns span the full rank-R column space and the complementary columns have the stated rank. Therefore the projected affine solution space has dimension s. Positivity implies s≥1: an all-positive homogeneous kernel vector projects onto a nonzero direction for every nonempty Q. This also confirms the positive density denominator. Integer extendability only reduces the possible projection set; it is not needed for the upper bound.

Consequently there are at most n^s ordered integer Q-tuples in [n]^q satisfying the projection equations: choose s free coordinates after row reduction, with the pivots uniquely determined by those values. In particular the projections of all proper solutions in the full interval produce at most n^s distinct ordered tuples; each has **q distinct values**. Associate to each such projection the decreasing event that *not all* of its q values belong to [n]_p, of probability 1−p^q. Harris' inequality for independent Bernoulli coordinates applied repeatedly to these decreasing events gives
       Pr(no full proper solution in [n]_p) ≥
       Pr(no projected tuple fully selected) ≥ (1−p^q)^(n^s).   (2)
Repeated projections or common supports may be deleted; retaining them in the product bound only makes the bound smaller. If the projection family is empty the absence event has probability one and the inequality is still valid.

If n p^(c(A)) does not tend to infinity, find a subsequence with n p^(q/s)≤C. Necessarily p→0 there (q/s finite positive), and n^s p^q≤C^s. For sufficiently large n, (2) is bounded below by exp(−2C^s)>0. On the absence event X_n=0. The positive-atom lemma excludes any non-atomic standardized limit, in particular N(0,1). The argument handles even the critical regime where np^c is a finite positive constant and there may be no simple Poisson law for X_n itself. This concludes Theorem A.

## 2. Exact rank-one mixture theorem with nonzero contracted columns

Use the source's partition notation: for a solution x its equality partition groups exactly equal coordinates; a partition π of [m] has l=|π| classes, and A_π contracts its columns by summing within each class, ordered by least class index. A solution with equality partition exactly π identifies bijectively with a proper solution of A_π y=b, by repeating each value at its prescribed coordinates. Their rank-preserving family is P(A)={π:rank A_π=rank A}; type–P solution counts sum over these disjoint equality types. The singleton partition is denoted ι, with A_ι=A.

Now assume the original equation has rank one and all m≥3 original coefficients are nonzero, with positivity and integer solvability as above. We can write it as one integer row (a_1,...,a_m) with b integer, treating any rank-one system with a fixed solvable right-hand side by choosing one nonzero equation since other rows are consequences. Abundance holds automatically for m≥3 because every retained column is nonzero. Fix any finite family P⊆P(A) containing ι. Assume every selected contraction with a nonempty proper-solution family has **no zero coefficient** (identically empty types can be omitted). No further positivity of the contracted systems is necessary for the variance upper bounds below, so in particular the result applies to all such mixtures within Theorem18's scope.

Let X_n be the count of the original proper solutions, and for π≠ι let Y_(π,n) be the proper count of that contracted equation, of arity l<m. Set T_n=X_n+sum_(π≠ι)Y_(π,n).

**Theorem B.** For every such rank-one family, the exact normality criterion of the full type mixture is
        (T_n−ET_n)/sqrt(Var T_n) ⇒ N(0,1)
        iff n(1−p)→∞ and n p^(m/(m−1))→∞.                    (3)
Moreover throughout the sufficient regime every contracted count has centered L² norm negligible relative to that of X_n, and Var(T_n)/Var(X_n)→1. This replaces the condition in Theorem18 demanding every selected contraction exceed its own threshold by the exact proper threshold in this large class; some contracted types can be below their own threshold or asymptotically absent.

### Counting and variance upper bounds

For a fixed one-row equation of arity l, with every coefficient nonzero and any fixed right-hand side, there are O(n^(l−1)) proper solutions: choose l−1 entries and solve for the remaining coordinate. (The constant depends only on the equation.) Let Y be this count in [n]_p. Write Y as the sum of indicators of inclusion of the support of each ordered solution. Two indicators with disjoint supports are independent. With overlap q (1≤q≤l), their covariance is
       p^(2l−q)−p^(2l) = p^(2l−q)(1−p^q)
                         ≤ q (1−p)p^(2l−q).
All such covariances are nonnegative.

Pairs with identical support (q=l) number O(n^(l−1)), because for each first ordered solution there are at most l! reorderings with that support. For 1≤q<l, fix the overlap matching pattern between the two ordered tuples; there are finitely many patterns depending only on l. The two equations on their 2l−q union variables have rank two, since each has a variable belonging only to its own support with a nonzero coefficient. Choosing free coordinates gives O(n^(2l−q−2)) possible ordered pairs with that matching pattern. Hence whenever np≥1,
       Var Y ≤ C (1−p)[ n^(l−1) p^l
                           + n^(2l−3) p^(2l−1) ].             (4)
The second term sums q<l terms, bounded by the q=1 term times a constant because each successive q reduces a factor np≥1. For l=1 there are no such terms and just the first term suffices. This proof neither demands distinct coefficient values nor assumes a nonempty proper family of the contracted equation.

### Matching lower bound for the original proper count

For the original positive rank-one equation there are Θ(n^(m−1)) ordered proper integer solutions inside [n] for all sufficiently large n. The upper bound is as above. For completeness, positivity gives a rational kernel direction in the strictly positive orthant. Irredundancy means no equality hyperplane x_i=x_j contains the rational kernel. Avoiding finitely many proper hyperplanes inside its nonempty positive relatively open part gives a strictly positive rational kernel vector with pairwise distinct coordinates, hence an integer such vector v after scaling. Choose one fixed integer solution x_0 of the inhomogeneous equation. For an integer translate x_0+t_n v with t_n=floor(n/(2 max_i v_i)), all its coordinates, and all pairwise gaps, are bounded away from the interval endpoints or zero respectively by constants times n for large n. The rational kernel has an integer basis of m−1 linearly independent vectors (clear denominators of a rational basis; no claim of full lattice index one needed). Add arbitrary integer combinations of these basis vectors with coefficients bounded in magnitude by δ n for a sufficiently small fixed δ>0. The perturbations preserve membership in [n]^m and pairwise distinctness by the positive n-scale margins, and the coefficient choices are injective. This gives Ω(n^(m−1)) proper solutions.

The diagonal indicator terms then yield lower bound c(1−p)n^(m−1)p^m for Var X_n, since each has variance p^m(1−p^m)≥(1−p)p^m. A second lower bound comes from pairs of proper solutions sharing exactly one coordinate value. Let D_j count ordered full-interval proper solutions containing j. Sum_j D_j is m times the total proper count, so Cauchy–Schwarz gives
       sum_(j=1)^n D_j² ≥ (sum_j D_j)^2/n = Ω(n^(2m−3)).
This sum counts ordered pairs weighted by their support overlap cardinality. By the same independent-rank count as before, pairs with overlap 2≤q<m number O(n^(2m−q−2))=O(n^(2m−4)); pairs with identical support number O(n^(m−1))=O(n^(2m−4)) since m≥3. Weighted multiplicities are at most m, fixed. After removing these terms, there remain Ω(n^(2m−3)) ordered pairs with exactly one overlapping value. Each such pair has covariance p^(2m−1)(1−p). No negative covariances need be subtracted. Combining both lower bounds (or noting the maximum is at least half the sum) and the upper (4) for l=m proves, uniformly in p with np≥1 and p∈(0,1),
       Var X_n ≍ (1−p)[ n^(m−1) p^m
                          + n^(2m−3) p^(2m−1) ].              (5)

### Sharp criterion

For the original one-row matrix with no zero coefficient, r_Q=0 for every nonempty proper Q (the complement has a nonzero column), whereas r_[m]=1. Thus c(A)=m/(m−1). The sufficient conditions in (3) imply np→∞, so for every l<m, (4) and (5) imply
       Var(Y_l)/Var(X_n)
          ≤ C max{ (np)^(-(m−l)), (np)^(-2(m−l)) } → 0.
Here the ratio of sums of two nonnegative terms is at most the larger of their separate ratios. The same conclusion holds throughout the family P by finiteness. Therefore the centered sum of all contracted counts has L² norm o(sqrt(Var X_n)) by the triangle inequality, even though the indicators of different types can be dependent. The reverse triangle inequality for the centered L² norms also gives sqrt(Var T_n)/sqrt(Var X_n)→1. The source's Theorem4 proves normality for X_n in this regime, and Slutsky now proves normality for T_n with its **own** exact mean and variance.

Necessity of n(1−p)→∞ is the full-set atom from Theorem A. If n p^(m/(m−1)) is bounded along a subsequence, then p=O(n^(-(m−1)/m))→0. For every selected arity l≤m, its expected count is O(n^(l−1)p^l)=O(n^(l/m−1))=O(1). Since there are finitely many types, the total expected number of supports fully selected is bounded. Apply Harris to all decreasing events excluding each possible ordered solution support: if a type has l distinct values per solution, each exclusion probability is 1−p^l; their product is bounded below by exp(−2 sum expected counts), a fixed positive constant on this subsequence (all p^l≤1/2 for large n). Hence T_n=0 with probability bounded below. The atom lemma excludes normality. This proves Theorem B.

## 3. Explicit negative answer to the general converse: additive quadruples

Take A=(1,1,−1,−1), b=0. The original equation is positive (e.g. positive integer proper solution (1,4,2,3)) and abundant; c(A)=4/3. Its proper ordered solutions are additive quadruples with four distinct values. In the source's rank-preserving family P(A), the only additional equality types actually realized by solutions are the contractions of two entries on the same side:
       π_L={{1,2},{3},{4}} giving 2a=c+d,
       π_R={{1},{2},{3,4}} giving a+b=2c,
with three distinct values. Indeed any equality across opposite sides of a+b=c+d forces the remaining opposite-side entries equal as well, making all contracted columns sum to zero within classes and rank zero; these are trivial and not in P(A). If a same-side equality occurs on both sides, the midpoint equation forces all four equal, again rank zero. No other realized pattern with repetitions remains. The two displayed contracted equations have rank one, all their coefficients nonzero, positive kernels and proper positive solutions (e.g. 2·2=1+3), hence satisfy the exact relevant P0(A) and rank-preserving hypotheses of source Theorem18. Unrealized rank-preserving partitions are immaterial by its own eligibility condition. One may choose P={ι,π_L}, {ι,π_L,π_R}, or the full P(A), with the same conclusion below. Thus the full nontrivial count in the actual source definition falls within Theorem B and satisfies (3) with exponent 4/3.

Each displayed 3-term contraction has density c=3/2. At p=n^(−7/10),
       n p^(4/3)=n^(1/15)→∞,
       n p^(3/2)=n^(−1/20)→0,
       n(1−p)→∞.
Theorem B proves a standard normal limit for the exact centered, exact variance normalized nontrivial count even while the source's all-contractions threshold condition fails. This is a direct counterexample to an only-if version of Theorem18 as proposed in its concluding remarks, not to its valid sufficiency statement. In this particular window the repeated 3AP counts in fact have vanishing second moments: from the overlap counts above E(Y²)=O(n²p³+n³p⁵+n⁴p⁶)=o(1), whereas Var X_n≥c n³p⁴→∞. We give these simple numbers to make the counterexample independently transparent. Theorem B, rather than just this one example, settles all rank-one no-zero-contraction families.

## 4. Boundary example: a rare zero-column type can leak variance

The nonzero-contracted-coefficient assumption in Theorem B cannot simply be omitted. Take the positive abundant rank-one equation A=(1,−1,1,−2), b=0; (8,7,5,3) is a strictly positive proper solution. Select P={ι,π} where π={{1,2},{3},{4}}, with contraction A_π=(0,1,−2). This contraction is rank-preserving, positive and irredundant: for example the distinct positive triple (1,6,3) solves 0z+a−2b=0. Thus the family meets the actual Theorem18 assumptions. The zero coefficient is the free coordinate z; its proper solutions have form (z,2k,k) with z,k,2k distinct positive entries in [n].

Again take p=n^(−7/10). The original proper count X_n has a CLT by Theorem4 since c(A)=4/3. Its variance is bounded above and below by constant multiples of n³p⁴ via (5): the other term n⁵p⁷ is n^(1/10)=o(n^(1/5)) and 1−p→1. Write Y_n for the collapsed count. For it to be positive at least one pair (k,2k), k≤n/2, must lie in [n]_p, so
       Pr(Y_n>0) ≤ (n/2)p² = O(n^(−2/5))→0.
Also EY_n≤n²p³=O(n^(−1/10))→0. Thus the contracted count is absent with high probability and has negligible mean.

But it is not negligible in variance. For a fixed k≤n/2 and an ordered pair of different free values z,z' outside {k,2k}, the two selected contracted triples share exactly the pair {k,2k}. Their covariance is p⁴−p⁶≥p⁴/2 eventually, and the number of these ordered pairs of solutions is floor(n/2)(n−2)(n−3)=Θ(n³). Every covariance of Bernoulli support indicators is nonnegative, so Var Y_n≥c n³p⁴. In particular Var Y_n≥c' Var X_n for large n. Cross covariance between X_n and Y_n is also nonnegative for the same support-indicator reason. Therefore, with T_n=X_n+Y_n, 
       Var X_n/Var T_n ≤1/(1+c')<1.
The centered Y_n tends to zero in probability, and Var T_n≥Var X_n→∞. Consequently (Y_n−EY_n)/sqrt(Var T_n)→0 in probability. Pass to a subsequence on which Var X_n/Var T_n→a∈[0,1/(1+c')]. Then Slutsky applied to the exact normalized X_n CLT gives
       (T_n−ET_n)/sqrt(Var T_n) ⇒ N(0,a)
along that subsequence, with a=0 meaning the deterministic zero limit. This cannot be the standard normal. Thus proper normality plus high-probability absence of every extra selected contraction does **not** suffice for exact variance-normalized normality. The variance leakage from rare configurations with many free-coordinate copies is a concrete barrier to any general criterion simply discarding subthreshold types. No full classification of arbitrary zero-column contraction mixtures is asserted.

## 5. Source, scope and priority

Direct actual published Rué–Wötzel LAA649 (2022)122–151 DOI10.1016/j.laa.2022.05.003, preprint v2 Definitions1–6, Theorems4,7,18 and concluding Section4 checked. In particular Section4 expressly separates its settled strictly balanced homogeneous converse from the proper non-strictly-balanced case and asks the general only-if. We use their Theorem4 sufficiency as a black box, do not claim a new normality proof in that regime, and credit the earlier Ruciński graph count analogue and Rué–Spiegel–Zumalacárregui threshold work as the source does. The proof of (2) uses classical Harris inequality for the Bernoulli product measure and elementary affine projection. The rank-one result uses elementary overlap rank and variance comparison; the new content is applying these to establish the exact criterion for the indicated mixtures, disprove the literal general converse, and isolate the zero-column leakage barrier. Theorem A requires the exact source assumptions, with no claim for arbitrary degenerate integer systems. Theorem B requires all active contracted columns nonzero. Full critical Poisson/compound limits, local limits, higher-rank mixture necessity and arbitrary zero-column classifications are not asserted.

Own repository exact source ID 2111.03526 search zero; raw WRS14,045 and AIRR5,021 source/author/title/linear systems normality terms zero. Targeted current and historical source-ID, author, proper-solution converse, random-set projection/Harris, Theorem18 converse and counterexample searches returned the source and Wötzel's 2022 dissertation announcements (which still describe sufficient conditions and certain necessary cases), and no exact later theorem. The published source and author-local repository link were checked. Independent priority/cold audit requested. No external outreach or upload.
