# Every fixed excess of the greedy square algorithm

Write G(n) for the number of steps of subtracting the largest possible positive square until zero, L(n) for the least number of squares, and E(n)=G(n)−L(n) ([A062535](https://oeis.org/A062535)). All counts below concern positive n≤X. Put e_j=1−2^(−j), C_1=1 and C_j=C_(j−1) 2^(e_(j−1))/(1+e_(j−1)) for j≥2.

Define R_t(j) as the coefficient of z^t in ((1+z^4+2z)/4)^j modulo z^8−1 (0≤t≤7). Put
$$
 p_j=\frac{R_7(j)+R_4(j)/4+R_0(j)/12-2^{-j}/6}{1-2^{-j}}.
$$
For every fixed excess d≥0, with j=d+4 and δ_j=2^(−j)/(j+1),
$$
 \#\{n\le X:E(n)=d\}=C_jp_j X^{e_j}+O_j(X^{e_j-\delta_j}).
$$
Additionally, conditional on G(n)=j for fixed j≥3, the limiting frequencies of L=1,2,3,4 are 0,0,1−p_j,p_j. In particular every fixed excess occurs infinitely often, but with natural density zero. All estimates are for fixed j; they do not describe j growing with X.

**1. Counting greedy root patterns uniformly in the modulus.** Fix m≥1 and a j-tuple of residues modulo m. The number with precisely j greedy steps and these ordered root residues equals
$$
 C_j X^{e_j}/m^j+O_j(X^{e_{j-1}}),\qquad X\ge1,
$$
uniformly in m and the pattern, with e_0=0. At j=1 count roots up to √X by arithmetic progression. For the induction, let b be the first root. In the complete block b²≤n<(b+1)² the remaining j−1 roots range over precisely those greedy expansions of positive integers ≤2b. Sum the induction estimate over b<floor(√X) in the prescribed first residue. For β=e_(j−1), the weighted progression sum through T is T^(β+1)/(m(β+1))+O(T^β+1), uniformly in m (partial summation of the elementary progression count). The sum of errors is O_j(X^((1+e_(j−2))/2))=O_j(X^{e_{j-1}}). The omitted last partial block contributes O_j(1+X^(e_(j−1)/2)), by the unrestricted induction estimate m=1. Endpoint rounding in the main integral has the same order. This proves the stated main term and constant. In particular all fixed residue vectors become equidistributed.

**2. Dyadic test for four squares.** Legendre and Lagrange give L(n)=4 exactly when n=4^a(8b+7). Thus the limiting local probability is the probability for Q=Σx_i² to have that shape for independent uniform 2-adic integer roots. This is simply an inverse-limit description of compatible finite uniform counts. A tuple is primitive at 2 if some coordinate is odd. Conditional on a fixed primitive residue vector modulo 4, the norm's higher bits are uniform in its given class modulo 8: choose an odd coordinate and vary it within its class modulo 4, keeping the others fixed. An odd square root in a given odd class modulo 4 has its square uniform on 1 modulo 8; modulo 2^k (k≥3) each such square has exactly two roots in that class, since the four roots of an odd square are x,−x,x+2^(k−1),−x+2^(k−1). Equivalently condition on all coordinate residues modulo 4 first: squares modulo 8 are then fixed and every primitive such fiber has the claimed uniform higher bits. No uniformity conditional on an individual odd residue modulo 8 is needed.

For clarity we use only the modulo-4 conditioning just described. On primitive fibers with Q≡7 mod8 the test is immediate. With Q≡4 mod8, Q/4 is odd and lands at 7 mod8 with probability 1/4. With Q≡0 mod8, write Q=8Y with Y uniform 2-adically. For Q to have the required shape, v2(Y) must be odd (probability 1/3), and its odd part must be 7 mod8 (probability 1/4); the resulting probability is 1/12. All other primitive fibers contribute zero. All-even fibers have total mass 2^(−j) and scale to the original problem after division of Q by 4. Half that mass is in each of the original norm classes 0 and 4 mod8 by parity of the rescaled sum. This gives
$$
 p_j=R_7+(R_4-2^{-j-1})/4+(R_0-2^{-j-1})/12+2^{-j}p_j.
$$
For j≥4, p_j>0: exactly three odd roots, a fourth congruent to 2 mod4, and the others divisible by 4 give Q≡7 mod8.

To justify the limit with a power saving, for m=2^J, J≥3, record the accepted norm classes whose valuation ≤J−3 and whose odd part has residue 7 modulo 8 at even valuation. The test uses only the vector modulo m. Indeterminate classes have Q divisible by 2^(J−2). For independent dyadic roots, let U_k=P(2^k|Q). Primitive fibers contribute at most 8·2^(−k) for k≥3 by the uniformity above, so U_k≤8·2^(−k)+2^(−j)U_(k−2). For j≥3 this implies U_k=O_j(2^(−k)) by geometric summation. Hence the accepted residue fraction differs from p_j by O_j(1/m); the same holds if indeterminate classes are included. Sum the uniform count in §1 over all accepted classes, separately with and without indeterminates: both counts are C_j p_j X^{e_j}+O_j(X^{e_j}/m + m^j X^{e_{j-1}}). Choose a power of two m comparable to X^(2^(−j)/(j+1)), increasing to 8 for bounded X. This proves the estimate for simultaneous G=j,L=4.

**3. Fixed excess.** For E=d one has G=d+L with 1≤L≤4. The contributions with L≤3 are bounded, without any local assumptions, by the unrestricted exact-length counts with G≤d+3. These are O_j(X^{e_{j-1}}), negligible even within the stated error. This proves the fixed-excess formula.

**4. Conditional minimum law.** Values of Q that are a sum of at most two squares cannot have valuation exactly one at any prime l≡3 mod4. For each such l≥7, a random vector of j≥3 roots modulo l² has a probability ≫1/l of this obstruction, with absolute constant. In fact fix all but its last two coordinates such that the partial sum of squares is nonzero mod l; at least fraction 1−2/l of assignments work (vary one coordinate). The last two must have a specified nonzero norm modulo l, admitting l+1 solutions by the norm map from F_(l²)^* onto F_l^*. Each resulting solution has a nonzero partial derivative, so a fraction 1−1/l of its lifts modulo l² have valuation exactly one. This yields a lower bound (1−2/l)(l+1)(1−1/l)/l². By CRT and §1 the limiting upper proportion of greedy length-j inputs with L≤2 is bounded by the product of the local non-obstruction probabilities over any finite set of such primes. The divergence of Σ1/l over primes l≡3 mod4 sends the product to zero. Combining with §2 gives the asserted limiting law.

**Prior results and boundaries.** Abo Khmiss conjectured the case d=0 in [A401548](https://oeis.org/A401548); it is already proved, including the exact coefficient (16/525)2^(17/8) and p_4=3/20, in the [public Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/efba3623ddf0310af7bc4dbdbb628ec07f7e6650/proofs/oeis-a401548.lean), which credits rkka02's lattice-counting and congruence plan and the ATLAS three-square formalization. Ordered-root residue equidistribution and the four-root local mechanism are prior ideas; the all-fixed positive excesses, all-depth conditional minimum law, and uniform-modulus power-saving estimates above are the extensions. No claim of independent priority for the zero-excess case or of a uniform-in-depth estimate.
