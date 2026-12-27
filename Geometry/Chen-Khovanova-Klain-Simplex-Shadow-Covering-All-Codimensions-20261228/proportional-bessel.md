# Fixed-simplex shadow covering at every proportional codimension: exact Bessel limiting profile

**Two independent internal cold mathematical audits passed; no external acceptance or formal verification claimed.**

## Context, exact statement and prior

This companion extends the frozen all-codimension fixed-simplex finite program and sharp sublinear-codimension theorem, exact file 15101 bytes SHA256 631e2c03614741f7226fec41ab4ec1489f990a9d997c1f2f2d35b6591837617a, \`Chen-Khovanova-Klain-Simplex-Shadow-Covering-AllCodimensions-Exact-Partition-Program-Unique-Optimizer-Sharp-SublinearCodimension-Asymptotic-Companion-20261228.md\`. We use its definitions and finite partition reduction, and include the relevant argument here. The source is Chen–Khovanova–Klain, *Volume bounds for shadow covering*, Trans. AMS 366 (2014), 1161–1177, arXiv:1109.1619, §6 and §7 Open Question 1 explicitly includes codimension constants, https://arxiv.org/pdf/1109.1619. This result remains limited to a fixed full-dimensional simplex container, not a general solution to their arbitrary-container question. Klain, *Containment and inscribed simplices*, arXiv:0905.3514, Theorem 1.3 p5, is the general projection-to-small-inscribed-polytope equivalence and is essential prior. The repository Dec26 codim-one exact optimum and companion sublinear asymptotic are explicitly credited. Live exact-source repository search surfaced only the codim-one packet. Conventional exact source and partition/volume searches yielded no earlier proportional Bessel profile; priority provisional.

Let m=n+1 and d be projection codimension, 1≤d≤n−1. Define C_{n,d} as the maximal volume ratio |K|/|L| when L is a fixed n-simplex and every (n−d)-dimensional orthogonal projection of K fits by translation in the corresponding shadow of L. Affine invariance makes this constant independent of the shape of L. 

**Theorem.** For every sequence d/m→δ∈(0,1),

   lim C_{n,d} = M(δ) := max_{c≥0} exp(−(1−δ)c) I₀(2√c),

where I₀ is the modified Bessel function and I₀(2√c)=Σ_{r=0}^∞ c^r/(r!)². The scalar maximum is attained at a unique c=cδ>0, equivalently

   [Σ_{r≥0} c^r/(r!(r+1)!)]/[Σ_{r≥0} c^r/(r!)²] = 1−δ.

An asymptotically optimal feasible convex polytope has the explicit simultaneous subset constraints from (9) below, all with the same slope cδ. No exact finite closed form claimed for proportional codimension; no limit result when d/m→1 with n−d bounded or diverging sublinearly. At δ→0 the limiting profile itself has M(δ)=1+δ²+O(δ³), consistent with, but not replacing, the separate uniform sublinear result.

## 1. Reduction and notation

Normalize the simplex to H={x∈R^m:Σx_i=0}, Δ={x∈H:x_i≥−1/m}. Feasibility is equivalent to the finite tests

   Σ_{D∈Π} h_K(−1_D)≤1                                                 (1)

for every partition Π into k=m−d blocks. Indeed, by Klain Theorem 1.3, all (k−1)-shadows fit iff every choice of at most k points of K fits simultaneously by translation in Δ. Given x^(1),...,x^(k), this is equivalent to Σ_i max_l(−x_i^(l))≤1 by explicitly solving translation-coordinate lower bounds with sum zero. Expanding the sum of maxima assigns each coordinate to one of k points. Maximization over the independent points yields the partition support sum. Fewer blocks reduce to exactly k by refinement and support subadditivity. This is a prior-derived specialization, not a new general shadow theorem.

Minkowski permutation averaging preserves (1) and by Brunn–Minkowski increases volume; the maximum can be sought among full-dimensional coordinate-permutation-symmetric bodies K containing zero, and exists by the finite-program companion. (For an independent elementary compactness argument, all such bodies have uniform coordinate bounds by (1), and the Hausdorff closed feasible class is compact by Blaschke's selection theorem.) Let

   a=a₁=h_K(−e_i), a_j=h_K(−1_D) for |D|=j,
   S=ma, B_m=m(S−1), q_j=j a−a_j, c_{j,m}=m² q_j.

These are defined for 1≤j≤d+1; q₁=c_{1,m}=0. Always a_j≥0, q_j≥0 by subadditivity, and q_j≤j a. In positive coordinates y_i=x_i+a, K lies in Σ y_i=S, y_i≥0, and satisfies

   Σ_{i∈D} y_i≥q_j for each |D|=j.                                    (2)

Partition feasibility reads

   Σ_{D∈Π} q_|D| ≥ S−1, equivalently (1/m) Σ_{D∈Π} c_{|D|,m} ≥ B_m.     (3)

We take K a maximum-volume symmetric optimizer for each m. Its ratio is at least 1 (Δ feasible), while its coordinate-simplex volume bound is S^{m−1}, so S≥1, B_m≥0. Also S is bounded uniformly when d/m→δ<1: take a point with x_i=−a, choose the j−1 smallest other coordinates, which sum to at most (j−1)a/(m−1). This gives a_j≥(m−j)a/(m−1). Summing over a partition of k blocks in (1),

   1≥ [(k−1)m/(m−1)]a = (k−1)S/(m−1),

therefore S≤(m−1)/(k−1)=Oδ(1). This is the simplex instance of the source-known containment dilation, with direct proof here.

## 2. Compactness of the scaled deficits

We first establish B_m=O(1) for the optimizer, and c_{j,m}=O_j(1) for every fixed j≥2. This ensures no candidate escapes the critical scale.

Fix an integer j≥2 and sufficiently large m so j≤d+1. Put h=q_j/j and z=m²h=c_{j,m}/j. By (2) at most j−1 coordinates of y may lie strictly below h. A subset with r<j coordinates below h, fixed identities, has volume ratio to Δ at most

   (m−1)!/(m−r−1)! ∫_{[0,h]^r} [S−(m−r)h−Σ_{i=1}^r y_i]_+^{m−r−1}dy
   ≤ (m h)^r [S−(m−r)h]_+^{m−r−1}.

This is the exact disintegration into coordinates of a simplex, dropping extra constraints; the common metric Jacobian cancels in ratios. For r=0 use the same formula with empty integral. Bound binom(m,r)≤m^r/r! and sum:

   |K|/|Δ| ≤ Σ_{r=0}^{j−1} z^r/r! [S−(m−r)h]_+^{m−r−1}
           ≤ C_{j,δ}(1+z^{j−1}) exp(B_m−z).                            (4)

For the last inequality, h≤a=S/m, so z≤m S=O(m), and B_m=O(m) from S bounded. The bracket is 1+(B_m−z+r z/m)/m. If nonpositive its powered positive part is zero. Otherwise log(1+t)≤t implies its power is at most exp(B_m−z+O_{j,δ}(1)), uniformly because r fixed and (|B_m|+z)/m bounded.

Now choose a fixed integer J>1/(1−δ). Let l=floor(d/(J−1)), r=d−l(J−1)∈{0,...,J−2}. There is a partition consisting of l blocks of size J, r blocks of size 2, and the remaining singletons, because lJ+2r≤m eventually (δ J/(J−1)<1). Its number of blocks is m−[l(J−1)+r]=m−d=k. Equation (3) or its unscaled version yields S−1≤l q_J+r q₂. Since q₂≤2a=O(1/m), we obtain

   z_J=m² q_J/J ≥ (m/(Jl))(B_m−O(1))
                      ≥ κ B_m−O(1)                                  (5)

with some κ>1 independent of large m, since m/(Jl)→(J−1)/(Jδ)>1. As B_m→∞ the right side of (4) for j=J vanishes uniformly over z≥κ B_m−O(1): polynomial times exp(−z) decreases for large z, and exp(B_m−κ B_m) dominates. This contradicts the maximal ratio ≥1. Hence B_m bounded. Applying (4) for each fixed j with this bound proves z=O_j(1), as required.

Consequently along any subsequence of optimizers one can take a further subsequence with B_m→B≥0 and c_{j,m}→c_j≥0 simultaneously for all fixed j (diagonal selection); c₁=0. The entire simplex has volume ratio S^{m−1}→exp(B).

## 3. Limiting partition inequalities imply an affine minorant

Write μ=1/(1−δ)>1 and b=B/(1−δ). For any finitely supported probability vector p_j on positive integers with Σj p_j=μ, one has

   Σ_j p_j c_j ≥ b.                                                   (6)

To see this, approximate a partition with k=m−d blocks by taking floor(k p_j) blocks of size j, then fill the bounded remaining block count with singletons. The sum of block sizes differs from m by o(m), since k/m→1−δ and Σj p_j=μ. Modify o(m) distinct blocks by one upward or downward unit to give exactly m elements. For increases choose any distinct blocks. For decreases a positive proportion have size at least two because μ>1, so sufficient blocks remain. Block sizes stay bounded by a fixed constant; for large m all allowed. Their count proportions tend to p_j. Apply (3), using bounded scaled deficits for every fixed size proved above; divide by k/m to obtain (6).

There exists an affine minorant of the whole sequence (c_j) at height b on μ. Explicitly, if j<μ<l then apply (6) to the two-point distribution with mean μ, obtaining

   (b−c_j)/(μ−j) ≤ (c_l−b)/(l−μ).

If μ is an integer then c_μ≥b by its one-point distribution. Since the left set of integer j is finite nonempty and each right slope is bounded below by its maximum, choose finite v between these left and right slopes. This yields c_j≥b+v(j−μ) for every positive integer j. From j=1 and c₁=0, v≥b/(μ−1)≥0. Set w=μ v−b, so w≥v≥0. Then

   c_j ≥ v j−w for all j, and B=v−(1−δ)w.                              (7)

This argument does not assume the finite-dimensional optimizer has affine support minima; the minorant only uses its actual limiting partition budgets.

## 4. Exponential spacings and compound-Poisson upper bound

Uniform y on the positive simplex sum S can be realized as y_i=S E_i/Σ E_l with independent Exp(1) variables. Its ordered smallest coordinates, scaled by m², converge jointly for each fixed count to (T₁,T₂,...) where T_i are successive times of a rate-one Poisson process on (0,∞). Indeed the exponential order-statistic spacings are independent exponentials with rates m,m−1,...; multiply by m and use Slutsky with ΣE_i/m→1 and S→1. This argument requires no coupling of the deterministic bodies across m.

For a fixed integer L, actual constraints (2) for all subsets imply Σ_{i=1}^j m² y_(i)≥c_{j,m} for every j≤L, since the j smallest coordinates minimize the j-subset sum. Their limiting probabilities converge (the boundaries of each inequality at fixed value have measure zero, because the limit order statistics have a joint continuous density). Along the selected subsequence, the maximal volume ratio upper limit is at most exp(B) P(Σ_{i≤j}T_i≥c_j for every j≤L). Then use (7) and let L→∞ by continuity of probability on nested events to bound it by

   exp(B) P(Σ_{i≤j}T_i≥v j−w for all j≥1)
    = exp(v−(1−δ)w) P(Σ_{T_i<v}(v−T_i)≤w).                            (8)

The identity follows since the maximum over j≥0 of Σ_{i≤j}(v−T_i) is the sum of its positive terms, and only finitely many T_i<v almost surely. If v=0, (7) and B≥0 force w=0 and the bound is 1.

For v>0, the Poisson count N of T_i<v has law Poisson(v), and conditional on N=r the unordered times are iid Uniform(0,v). Their deficits divided by v are iid Uniform(0,1). Write F_r(s)=P(U₁+...+U_r≤s), with F₀(s)=1 for s≥0. For s=w/v≥1, integrating the cube restricted by the sum gives

   F_r(s) ≤ s^r/r!,

the volume of the entire nonnegative orthant simplex sum≤s. Equality for s=1, including r=0. Therefore (8) is bounded by

   exp(−(1−δ)w) Σ_{r=0}^∞ (v^r/r!) F_r(w/v)
   ≤ exp(−(1−δ)w) Σ_{r=0}^∞ w^r/(r!)²
   ≤ M(δ).

Every subsequential upper limit of the optimizers is bounded this way: (4) and compactness guarantee a further subsequence with simultaneous limits, and volume ratios are bounded by S^{m−1}=O(1) after B_m bounded. This proves the global limsup bound.

## 5. Matching feasible polytope and lower limit

Fix c≥0. Choose q=c/m², S=1+dq and consider the explicit symmetric polytope in positive coordinates

   y_i≥0, Σ y_i=S,
   Σ_{i∈D}y_i≥(|D|−1)q  for every 2≤|D|≤d+1.                          (9)

It lies in the fixed hyperplane H after subtracting S/m per coordinate. Its support budgets are ≤a_j=j S/m−(j−1)q, nonnegative for large m (because S≥1 and q=O(1/m²)). Every partition of k blocks has sum a_|D|=S−dq=1. Thus (1) proves its actual shadow feasibility, with no merely approximate projection argument.

The ambient simplex volume ratio S^{m−1}→exp(δ c). For finite L, exponential-order-stat convergence gives limiting probability of the first L simultaneous constraints as P(Σ_{i≤j}T_i≥(j−1)c for all j≤L). To pass to all sizes up to d+1, a fixed j-subset sum divided by S has Beta(j,m−j) density, and for sufficiently large m all j≤d+1<m. A union bound gives for any L≥2

   P(any violated constraint with L<j≤d+1)
      ≤ Σ_{j>L}^ {d+1} binom(m,j) (m^j/j!)[(j−1)q/S]^j
      ≤ Σ_{j>L} (e² c/j)^j.

The density bound follows from beta normalizing constant ≤m^j/(j−1)! and integration, exactly as in the sublinear-codimension companion. The series tail tends to zero independently of m for fixed c. Thus full constraint probability converges to P(Σ_{i≤j}T_i≥(j−1)c for all j≥1). As in (8) this is P(Σ_{T_i<c}(c−T_i)≤c). For c>0 condition on Poisson(c) count, and the cube simplex volume is exactly 1/r! here. Consequently the probability is exp(−c) Σ c^r/(r!)². At c=0 it is one. Multiplying by the ambient simplex ratio gives precisely exp(−(1−δ)c) I₀(2√c). Take the supremum over c≥0 to match the limsup.

## 6. Unique scalar maximum and checks

Let A(c)=Σ c^r/(r!)². At c≥0,

   A'(c)/A(c) = [Σ c^r/(r!(r+1)!)]/[Σ c^r/(r!)²].

This ratio is E[1/(N+1)] where N has the discrete distribution proportional to c^r/(r!)² (for c=0 the atom at 0). For c>0 its derivative is Cov(1/(N+1),N)/c, strictly negative because all integer probabilities positive and 1/(r+1) strictly decreases. As c→∞, for every fixed r₀ the mass of N≤r₀ tends to zero by comparing to the r₀+1 term, so the expectation tends to zero. It starts at one at c=0. Hence log(exp(−(1−δ)c)A(c)) has derivative decreasing continuously from δ>0 to −(1−δ)<0. Its unique zero is cδ>0 and is the unique global maximum. This also proves finiteness of the maximum, without using Bessel asymptotics.

Near δ=0, A'/A=1−c/2+O(c²), hence cδ=2δ+O(δ²); log A=c−c²/4+O(c³). Thus log M(δ)=δ²+O(δ³) and M(δ)=1+δ²+O(δ³). This is a consistency check of the profile, not a replacement for the earlier theorem uniform over sublinear d. All proofs are within fixed-simplex container scope, and no assertion about arbitrary-container constants, δ→1 joint limit, closed finite-n optimizer form, or externally established novelty is made.
