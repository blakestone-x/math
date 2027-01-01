# Both logarithmic factors are necessary for connectivity-threshold PSD sparsification

## A negative answer to Basu–Kothari–Liu–Meka Question 1.12, with exact diagonal and uniformly conditioned examples

Blake Stone — January 1, 2027

### Abstract

Basu, Kothari, Liu and Meka introduced the connectivity threshold N* of a family of positive-semidefinite matrices and proved an all-subset Loewner sparsification bound of order N* log d log r for fixed accuracy, where d is the matrix dimension and r the family size. Their Question 1.12 asks whether both logarithms can be eliminated at constant error (for example 0.9). We answer negatively, and show that *neither* logarithm can be removed in the arbitrary-family setting: there are pairwise distinct rational diagonal PSD matrices with N*=3 and dimensions d=m2^m, family sizes r≈m1000^m, such that every 0.9-sparsifier of the full sum uses at least m²/20 terms. This is Ω(log d log r) and matches the two-log upper bound up to constants on these families. The construction combines a subset-coordinate diagonal system with geometric multiplicities on nested layers; a coefficient count across two complementary coordinates forces many different types per layer even with arbitrary nonnegative reweighting. The product lower bound remains valid for positive definite equal-trace matrices after a simple explicit modification. We also give a minimal N*=2 example with exact greedy logarithmic support and an N*=3 example of uniformly well-conditioned, equal-trace, positive definite matrices (condition number 5) whose exact optimal support is ceil(m/16). These results concern arbitrary PSD families, as posed in Question 1.12; they do not assert the same lower bound for Cayley graph generators or graph edge Laplacians.

## 1. Definitions and full negative answer

Let A={A_1,...,A_r} be a finite family of nonzero real symmetric positive semidefinite d×d matrices. Write \(X\preceq Y\) for Loewner order. Following [1, Definitions 1.3–1.4], for α>0 let N(α;A) be the least positive integer q such that every T⊆[r] with |T|≥q contains some i∈T satisfying
\[
 \alpha A_i\preceq\sum_{j\in T\setminus\{i\}} A_j.
\tag{1}
\]
If no subset threshold at most r works set N=r+1. Put
\[
 \alpha_0=\frac{\sqrt{7/3}-1}{2},\qquad
 N^*(A)=N(\alpha_0;A).
\tag{2}
\]
Observe 1/5<α_0<1/3, hence 5α_0>1 and (101/100)5α_0<2.

For ε∈(0,1), say a nonnegative coefficient vector μ on T is an ε-sparsifier if
\[
 (1-\varepsilon)\sum_{i\in T} A_i
    \preceq \sum_{i\in T}\mu_iA_i
    \preceq (1+\varepsilon)\sum_{i\in T}A_i .
\tag{3}
\]
Its size is |{i∈T: μ_i>0}|. This is exactly the arbitrary finite-family setup of [1]; the coefficients are not constrained to be rational or bounded. All our lower bounds apply to arbitrary nonnegative real coefficients.

Basu–Kothari–Liu–Meka [1, Theorems 1.5 and 3.5] establish the upper bound O(ε^{-2}N* log d log r) for ε≤1/2. In the discussion they ask explicitly (Question 1.12, printed p. 7 in arXiv version 2):

> Given any collection of matrices, can every sum of elements be sparsified to O(N*) elements at a constant error, for example 0.9?

The wording here is a paraphrase of the actual question; its quantifiers include every positive-semidefinite family, with no rank, normality, group, trace, or equal-scale constraints, and the weights must be supported on the summed subset as in (3). Their motivation includes potentially saving one logarithmic factor as in graph sparsification.

**Theorem 1 (sharp general obstruction).** For every integer m≥2 there is a family of pairwise distinct rational diagonal PSD matrices with
\[
 d=m2^m,\qquad r=m\frac{1000^m-1}{999},\qquad N^*=3
\tag{4}
\]
such that every 0.9-sparsifier of the *full family sum* has at least m²/20 nonzero coefficients. In particular, for these families the minimum number of terms is
\[
 \Theta(\log d\,\log r).
\tag{5}
\]
The upper direction in (5) is the existing [1, Theorem 1.5] applied at ε=1/2; its sparsifier at smaller error is also a 0.9-sparsifier. Since N*=3 and log d,log r both comparable to m, the lower bound matches the full product of logarithms. Thus no uniform O(N*) bound, O(N*log d) bound, or O(N*log r) bound is possible at ε=0.9 for arbitrary families. It even rules out any uniformly o(N* log d log r) bound evaluated on this sequence of examples. For smaller error ε≤0.9 the same lower bound applies.

For context, the all-subset qualifier of the original upper theorem is satisfied in the sense relevant to a refutation: if an upper bound held for every subset, it must hold in particular for T=[r]. We choose that single subset, not varying μ supports outside it.

## 2. A first exact example at the smallest possible N*

Let r=d=m and take
\[
 A_i=\operatorname{diag}(\mathbf1_{j\ge i}:1\le j\le m),\qquad 1\le i\le m.
\tag{6}
\]
These are nonzero nested diagonal projections. For any T of size≥2, its largest index i gives \(A_i\preceq A_k\) for any smaller index k∈T. Since α_0≤1, (1) holds for i. A singleton fails (1). Hence N*=2, the smallest possible value for a nonempty family of nonzero PSD matrices. The full target sum has diagonal (1,2,...,m).

Put ρ=(1+ε)/(1−ε)>1. In a weighted approximation define h(j)=Σ_{i≤j}μ_i. Its nondecreasing values must obey
\[
 (1-\varepsilon)j\le h(j)\le(1+\varepsilon)j
        \quad(1\le j\le m).
\tag{7}
\]
In particular h(1)>0, so index 1 must be selected. On each interval between successive selected indices h is constant, say on [a,b] with a,b integer and a≤b. The two endpoint inequalities force
\[
 b\le\lfloor\rho a\rfloor.
\tag{8}
\]
This condition is sufficient for a constant value on the interval: choose (1−ε)b, which is at most (1+ε)a. Consecutive such choices increase strictly because the endpoints b increase strictly, so their differences give positive selected weights.

Thus the exact optimum number of selected terms is the smallest k so that the greedy intervals cover [m], starting a_1=1 and recursively setting
\[
 b_j=\lfloor\rho a_j\rfloor,
 \quad a_{j+1}=b_j+1.
\tag{9}
\]
The last endpoint is truncated to m if needed. Necessity follows inductively: any first block ends no later than b_1 by (8); if the first j blocks of another feasible partition end no later than b_j, its next start is at most a_{j+1}, its next end at most b_{j+1} by monotonicity. Sufficiency follows from the preceding constant choice and positive weight differences. Since ρa_j<a_{j+1}≤ρa_j+1,
\[
 k_{\min}=\log_\rho m+O_\varepsilon(1).
\tag{10}
\]
For example a_j≥ρ^{j-1}, and by solving the upper affine recurrence a_j≤(1+1/(ρ−1))ρ^{j-1}; these two bounds and b_j≈ρa_j give (10).

This simple example gives a direct counterexample to Question 1.12 already for a nested family of projections. It does not establish separately that the two logs are necessary: here d=r=m and the lower order in (10) is one logarithm. The next construction forces both logs.

## 3. A uniformly well-conditioned family with exact optimal support

We first isolate the basic subset-coordinate system. Fix m≥1, κ>1, and let d=2^m with coordinates indexed by all subsets U⊆[m]. Set
\[
 B_i(U,U)=\begin{cases}\kappa&i\in U,\\1&i\notin U,\end{cases}
       \quad B_i(U,V)=0\ (U\ne V),\qquad i\in[m].
\tag{11}
\]
Every B_i is positive definite with eigenvalues between 1 and κ, condition number κ, and the same trace 2^{m−1}(1+κ). The matrices are distinct. For t=|T| and any i∈T, testing on coordinate U={i} proves that (1) cannot hold unless ακ≤t−1. If ακ≤t−1 then \(\alpha B_i\preceq\alpha\kappa I\preceq(t-1)I\preceq\sum_{j\in T\setminus\{i\}}B_j\), so it holds for every i. Therefore exactly
\[
 N(\alpha;\{B_i\})=\min(m+1,\lceil\alpha\kappa\rceil+1).
\tag{12}
\]

**Theorem 2.** The minimum number of nonzero coefficients in an ε-sparsifier of Σ_i B_i is exactly
\[
 k_{\min}=
 \max\left\{1,
 \left\lceil m\,
 \frac{\kappa^2(1-\varepsilon)-(1+\varepsilon)}
 {(\kappa-1)[\kappa(1-\varepsilon)+(1+\varepsilon)]}
 \right\rceil\right\}.
\tag{13}
\]
In particular with κ=5 and ε=0.9, N*=3 for m≥2 and k_min=ceil(m/16). Thus uniformly well-conditioned and equal-trace positive definite families already require Ω(log d) terms at N*=3.

**Proof.** Let K⊆[m] be the support with k=|K|≥1 (the full sum is positive definite, so k=0 is impossible), and W=Σ_i μ_i. The full target coordinate at U is m+(κ−1)|U|, while the approximation is W+(κ−1)Σ_{i∈K∩U}μ_i. At \(U=[m]\setminus K\) the approximation is W, giving the necessary inequality
\[
 (1-\varepsilon)[m+(\kappa-1)(m-k)]\le W.
\tag{14}
\]
At U=K it is κW, giving
\[
 W\le\frac{1+\varepsilon}{\kappa}[m+(\kappa-1)k].
\tag{15}
\]
The interval (14)–(15) is nonempty exactly when k is at least the real lower cutoff in (13), by multiplying by κ and collecting terms. Its upper endpoint is positive, and its lower endpoint strictly positive.

Conversely suppose k≥1 satisfies this inequality and choose any W in this interval. Give each selected type coefficient W/k. For U with a=|U∩K|, \(b=|U\setminus K|\), the approx coordinate is W+(κ−1)Wa/k and the target m+(κ−1)(a+b). The upper and lower inequalities in (3) are affine functions of a,b on the rectangle [0,k]×[0,m−k]. It suffices to check its four corners. At (0,m−k) the lower bound is (14), and the upper holds since (15) gives W≤(1+ε)m. At (k,0) the upper is (15), and the lower holds since (14) gives W≥(1−ε)m, so κW≥(1−ε)[m+(κ−1)k]. At (0,0) and (k,m−k) the necessary interval is simply (1−ε)m≤W≤(1+ε)m, which has just been noted. Thus all coordinates satisfy (3). This proves exact sufficiency and (13), including κ²(1−ε)≤1+ε where the maximum with one handles the possible nonpositive cutoff.

For κ=5, ε=9/10, the numerator in (13) is (25−19)/10=3/5; its denominator is 4(5/10+19/10)=48/5; their ratio is 1/16. Since 1<5α_0<2, (12) gives N*=3 if m≥2. Every parameter and matrix is rational here (although N* is evaluated with the original irrational constant α_0). \(\square\)

## 4. Nested layers force the product of both logarithms

We prove Theorem 1. Fix positive integers L,m with m≥2. Let R=1000 and q_j=R^{j−1} for j=1,...,L. On the diagonal, index coordinates by (h,U) with h∈[L] and U⊆[m]. Thus d=L2^m. In layer j there are q_j copies of each of the m types i∈[m], made strictly distinct by the rational positive scales
\[
 a_{j,t}=1+\frac{t}{100q_j},\qquad 1\le t\le q_j.
\tag{16}
\]
All lie in (1,101/100], and the scale list is the same for each type in that layer. For each triple (j,i,t) include the following diagonal matrix:
\[
 A_{j,i,t}(h,U;h,U)=
 \begin{cases}
  0& h<j,\\
  a_{j,t}\big(1+4\mathbf1_{i\in U}\big)&h=j,\\
  5a_{j,t}&h>j.
 \end{cases}
\tag{17}
\]
All off-diagonal entries are zero. These matrices are nonnegative, rational and pairwise distinct. Indeed different layers have a different earliest positive block, distinct types in the same layer differ on singleton coordinates in that block, and distinct t have different scales. The family size is r=mΣ_j q_j=m(R^L−1)/(R−1).

### 4.1. Exactly three for the connectivity threshold

If a subset of matrices intersects at least two layers, choose a matrix from a later layer j and a matrix from any earlier layer l<j. On every coordinate where the later one is positive, the earlier one has value 5a_{l,t}≥5, whereas the later has value at most 5.05. Thus \(\alpha_0 A_{\rm later}\preceq A_{\rm earlier}\), because α_0(101/100)<1. On earlier coordinates the later matrix is zero, so the inequality holds everywhere. This supplies the redundant element of (1) for every subset intersecting two layers.

In a single layer, all matrices vanish on the same earlier blocks and every diagonal entry on the remaining blocks is between 1 and 5.05. Any subset of at least three matrices has the sum of the other matrices at least 2 on each of these coordinates. Because α_0·5.05<2, (1) holds for every member in such a subset. Thus N*≤3.

To prove N*>2, choose two different types i≠i' in one layer with the same scale a_{j,t}. On its coordinate U={i} the first diagonal is 5a and the other a; since 5α_0>1 the first is not redundant. On U={i'} the opposite comparison fails. This two-element subset has no redundant member. Hence N*=3 exactly.

### 4.2. Counting the required types in every layer

Let μ be any nonnegative 0.9-sparsifier of the full family sum. Define actual unweighted mass M_j and reweighted mass W_j by
\[
 M_j=m\sum_{t=1}^{q_j}a_{j,t},\qquad
 W_j=\sum_{i=1}^m\sum_{t=1}^{q_j}\mu_{j,i,t}a_{j,t}.
\]
Let K_j be the set of types i for which at least one μ_{j,i,t}>0. Write k_j=|K_j| and H_j=(k_j/m)M_j, the total unweighted mass of all copies of the selected types. The identical scale list across types gives this equality exactly, independent of which copies were selected. Define previous-layer baseline masses
\[
 P_j=5\sum_{\ell<j} M_\ell,\qquad Z_j=5\sum_{\ell<j} W_\ell.
\tag{18}
\]
For j=1 both are zero. For j>1, test (3) on coordinate (j−1,[m]) of the previous block. All matrices from layers l≤j−1 have there the factor 5 times their scale, and all later matrices vanish. Therefore the approximation coordinate is Z_j and the target P_j. In particular
\[
 Z_j\le\frac{19}{10}P_j.
\tag{19}
\]
The geometric growth of q_j and (16) give M_j≥m q_j and M_l≤(101/100)m q_l, whence
\[
 \frac{P_j}{M_j}
 \le\frac{5(101/100)}{R-1}<\frac{1}{190}
 \qquad(j\ge1).
\tag{20}
\]
The inequality uses Σ_{l<j}q_l=(q_j−1)/(R−1) and is also valid for j=1.

Now test on *two* coordinates of block j. At \(U=[m]\setminus K_j\), no selected type receives factor 5, so the approximate sum is Z_j+W_j. The target is P_j+5M_j−4H_j. The lower inequality gives
\[
 Z_j+W_j\ge\frac1{10}(P_j+5M_j-4H_j).
\tag{21}
\]
At U=K_j, all selected types receive factor 5, so the approximation is Z_j+5W_j and the target P_j+M_j+4H_j. The upper inequality gives
\[
 Z_j+5W_j\le\frac{19}{10}(P_j+M_j+4H_j).
\tag{22}
\]
Both tests are legal for any selected set K_j, including K_j empty or full. No restriction on the coefficients or how many copies of one type are selected has been imposed.

Multiply (21) by five and subtract (22), eliminating W_j. Rearrangement yields
\[
 \frac{48}{5}H_j\ge\frac35 M_j-\frac75 P_j-4Z_j
             \ge\frac35 M_j-9P_j .
\tag{23}
\]
The second inequality uses (19). By (20) the last expression is greater than (3/5−9/190)M_j= (21/38)M_j. Since (48/5)(1/20)=12/25<21/38, (23) implies
\[
 H_j>M_j/20,\qquad k_j>m/20.
\tag{24}
\]
Thus each layer needs more than m/20 distinct selected types and hence at least that many nonzero coefficients, regardless of how many copies of any selected type appear in the sparsifier. Summing the lower bound over disjoint layers gives at least Lm/20 nonzero coefficients.

Finally choose L=m. Then d=m2^m, r=m(R^m−1)/(R−1) and the logarithms of both sizes are positive constant multiples of m asymptotically. The preceding exact connectivity calculation and the lower bound prove (4) and (5), together with the earlier [1] upper bound at ε=1/2. This completes Theorem 1.

The mechanism of this sharp lower bound is different from merely putting disjoint copies of the preceding example on separate blocks. Such a direct sum would increase the connectivity threshold. Here the earlier-layer tail values dominate later-layer matrices, so redundancy persists across all mixed-layer subsets while the geometric multiplicity scale forces a new set of selected types in each block. Distinct copies in (16) ensure no interpretation of a family as a set rather than an indexed multiset changes the construction.

### 4.3. Positive-definite, equal-trace sharpness

**Corollary 3.** The sharp product lower bound in Theorem 1 remains valid with pairwise distinct rational positive definite matrices all having equal trace, replacing d by 2d if needed, and keeping N*=3 and the same family size and support lower bound. Uniformly bounded condition number is not asserted for this modification.

First replace every matrix (17) by A'=A+ηI where η=1/(100r). The mixed-layer domination and within-layer redundancy inequalities used above persist, as adding the same ηI to both matrices preserves the appropriate inequality for α_0<1 (or for the sum of at least two others). The two same-scale different types remain nonredundant on their respective singleton coordinates: α_0(5a+η)>a+η, since a≥1, η≤1/100 and 5α_0−1>1/5. Consequently N*=3 as before; pairwise distinctness also persists.

In any approximation by the shifted matrices, put W_total=Σ μ_{j,i,t}. The last-block full-set coordinate (L,[m]) has values 5a_{j,t}+η across all layers, between 5 and 5.05+η. Its upper approximation bound gives 5W_total≤1.9(5.05+η)r<10r, hence W_total≤2r. Thus the common target and approximation shifts on every original coordinate are respectively ηr=1/100 and ηW_total≤2/100. In the proof of §4.2 replace P_j by P'_j=P_j+ηr and Z_j by Z'_j=Z_j+ηW_total. The previous-block coordinate for j>1 gives Z'_j≤1.9(P_j+ηr); for j=1 the last-coordinate estimate gives Z'_1≤2/100. Uniformly, Z'_j≤1.9P_j+2/100. The identical elimination in (23) now yields
\[
 \frac{48}{5}H_j\ge\frac35 M_j-9P_j-\frac{94}{1000}.
\]
Since (20) holds unchanged and M_j≥m≥2, the right side exceeds
\((21/38-47/1000)M_j>(12/25)M_j\).
Therefore H_j>M_j/20 still holds. This proves the desired support lower bound in full rank.

For equal trace, let T_0=2 max_i tr A'_i>0 and append d additional diagonal positions to every shifted matrix, each occupied by the same positive rational value c_i=(T_0−tr A'_i)/d. Every enlarged matrix then has trace T_0. The values c_i lie in [T_0/(2d),T_0/d], so their ratio is at most two. In the mixed-layer comparison α_0 c_later≤c_earlier because 2α_0<1, and in the within-layer comparison any two other c-values sum to at least the largest c-value. Thus all the original redundancy certificates persist on the new positions. The original singleton coordinates still make the two same-scale distinct types nonredundant, so N*=3 exactly. Positive definiteness and pairwise distinctness are preserved. Any approximation of the enlarged matrices restricts to an approximation in the original d shifted coordinates; hence the proved lower bound still applies. The factor-two dimension increase does not change logarithmic order. \(\square\)

## 5. Source and exact scope

[1] Arpon Basu, Pravesh K. Kothari, Yang P. Liu and Raghu Meka, *Sparsifying Sums of Positive Semidefinite Matrices*, arXiv:2508.08169v2 (January 1, 2026; original August 11, 2025), https://arxiv.org/pdf/2508.08169v2. SIAM SODA 2026, DOI 10.1137/1.9781611978971.216. Actual primary PDF Definitions 1.3–1.4 and Theorem 1.5 give the threshold and the O(ε^{-2}N* log d log r) all-subset sparsifier, respectively; Theorem 3.5 (printed pp.13–14) gives the precise general statement for T⊆[r], resolving the index typo T⊆[n] in the introductory Theorem 1.5. Actual Question 1.12 in §1.2 (printed p.7) asks specifically for O(N*) at error 0.9. The proof of the upper theorem is credited and not repeated. The current preprint page identifies v2 as the latest available revision.

[2] *Open Problems in Numerical Linear Algebra*, canonical RA-56 (December 30, 2026 check), https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-56/README.md. The problem registry repeats the exact threshold and arbitrary PSD question, as open. The registry was used as a pointer, not as a substitute for [1].

[3] *Many Hamiltonians Are Sparsifiable*, arXiv:2605.02211, https://arxiv.org/abs/2605.02211. Adjacent work invokes the BKLM connectivity threshold and extends applications of the upper theorem to Hermitian local operators. Our examples have no such locality or Hamiltonian structure; no claim is made against structured applications.

The explicit counterexample resolves the unrestricted arbitrary-PSD Question 1.12 in [1] negatively. More strongly the product of the two logarithms in the universal bound is necessary, already with N*=3 and for commuting rational diagonal matrices, even positive definite with equal trace by Corollary 3. The separate example (11) is uniformly conditioned, but Corollary 3 does not claim the two-log lower bound with uniformly bounded condition number. The graph and Cayley-specialized questions remain separate. Current direct source searches for the exact source, connectivity-threshold logarithmic obstruction, nested PSD and sharp PSD lower bounds found the original source, the Dec30 registry entry and related upper applications, but no matching negative theorem. Own broad current untruncated category-tree searches across Algebra, Combinatorics, Linear-Algebra, Mathematical-Physics, Matrix-Theory, Numerical-Analysis and Theoretical-Computer-Science found no Basu–Kothari–Meka, PSD sparsification, positive semidefinite sparsification, connectivity threshold or RA-56 matches. Fresh WRS 14,045-entry and AIRR 5,212-entry raw whole-record semantic searches found no exact result, and native Luminary queries returned no related theorem. The direct source Definition 1.4, Theorem 1.5 and Question 1.12 were also independently checked by the prior-review lane; its cold mathematical audit reconstructed all three original constructions. No claim of external peer review or machine verification.
