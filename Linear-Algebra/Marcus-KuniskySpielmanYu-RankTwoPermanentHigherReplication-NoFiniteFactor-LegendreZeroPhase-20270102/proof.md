# The rank-two permanent replication inequality stops at two copies: Legendre zeros and an obstruction to every higher power

## Abstract

The rank-two permanent inequality conjectured by Adam Marcus in 2021 and proved by Kunisky, Spielman and Yu in 2026 compares two identical replications with the square of a permanent. We prove that the natural extension to ANY fixed integer m≥3 fails in the strongest possible sense: even for real rank-two matrices A with permanent zero, the permanent of A⊗J_m can be strictly positive. Hence no finite multiplicative prefactor, even depending arbitrarily on the matrix order and the replication count, can give a universal upper bound by per(A)^m. The counterexamples arise from exact Legendre-polynomial evaluations and the classical interior oscillation asymptotics at zeros of lower degree. For every m≥3 the positive obstruction occurs at a positive limiting proportion of the zeros, with an explicit phase formula. The zero-permanent witnesses may moreover be chosen with integer entries. The same mechanism disproves every higher-power pointwise comparison for finite free additive convolution and finite free multiplicative convolution, even with identical input polynomials, and with strictly positive real roots in the multiplicative case. The two-copy inequality is prior and not reproved.

## 1. Statement and relation to the 2026 theorem

For an integer m≥1 write J_m for the unnormalized m×m all-ones matrix. Fix A∈R^{n×n}. The canonical factorial-normalized higher-copy comparison is

$$\frac{\operatorname{per}(A\otimes J_m)}{(mn)!}
\le\left(\frac{\operatorname{per}(A)}{n!}\right)^m.\tag{1}$$

For m=1 equality is immediate. For m=2 this is precisely the inequality posed in Conjecture 10 of A. W. Marcus [M, §4, arXiv:2108.02528v1] and proved by D. Kunisky, D. A. Spielman and X. Yu [KSY, arXiv:2608.28520v1] for all real matrices of rank at most two, allowing negative entries. Its normalization is the sharp central binomial coefficient when unnormalized. [KSY] also proves the equivalent squared finite free convolution inequalities. These results are explicitly prior. Extension to any number of convolution factors while retaining power two is reported by [G, arXiv:2612.39513]; that is a different operation from increasing the replication power. We do not claim the 2021 conjecture as open or a first proof of any of these results.

**Theorem 1.** For every fixed integer m≥3 and every sufficiently large even integer n there exists an integer rank-two n×n matrix A such that

$$\operatorname{per}(A)=0,\qquad \operatorname{per}(A\otimes J_m)>0.\tag{2}$$

In particular no finite prefactor C_{n,m} can make the inequality valid for all real rank-at-most-two matrices of those orders, even allowing the coefficient to depend arbitrarily on n,m. The same failure holds with |per(A)|^m on the right. At every such even order the ratio of the left side to |per(A)|^m is unbounded even over rational rank-two matrices with nonzero permanent.

**Theorem 2.** For every fixed m≥3 and every sufficiently large even degree n there exist identical monic real-rooted polynomials p=q of degree n and a real point y with

$$
(p\boxplus_n p)(y)=0,\qquad
(p^m\boxplus_{mn}p^m)(y)>0.\tag{3}
$$

There also exist identical monic polynomials q with strictly positive real roots and a positive real point y with

$$
(q\boxtimes_n q)(y)=0,\qquad
(q^m\boxtimes_{mn}q^m)(y)>0.\tag{4}
$$

Here the operations are the standard finite free symmetric additive and multiplicative convolutions of the indicated degrees. Thus any proposed universal higher-power bound with finite prefactor, at these orders, fails. The witnesses have repeated roots (permitted in the literal comparison); by continuous perturbation the ratio is also arbitrarily large for strictly distinct roots and nonzero denominator.

These statements classify the replication powers for which (1) can hold in the full real rank-two class: exactly one and two. The assertions concern signed real permanents, not the separate inequalities for entrywise nonnegative matrices.

## 2. Exact Legendre formula

Let P_l denote the ordinary Legendre polynomial of degree l normalized by P_l(1)=1. The classical binomial representation is

$$2^l P_l(x)=\sum_{j=0}^l\binom lj^2(x+1)^j(x-1)^{l-j}.\tag{5}$$

For completeness this follows immediately from Rodrigues' formula, differentiating (x−1)^l(x+1)^l exactly l times by Leibniz. Choose

$$B(x)=\begin{pmatrix}x+1&x-1\\1&1\end{pmatrix}.\tag{6}$$

Its determinant is 2 and therefore rank is two for every real x. The matrix B(x)⊗J_l has two blocks of l rows and two blocks of l columns, constant on each rectangle. For a permutation matching exactly j rows of the first block to columns of the first block, the other three block counts are respectively l−j,l−j,j. The number of such permutations is (l!)² binom(l,j)²: for example choose which first-block rows go to first-block columns and which second-block rows go to those columns (two binomial factors), and then permute the chosen l rows bijectively to the first l columns and the remaining l rows to the others. Its product is (x+1)^j(x−1)^{l-j}. Consequently

$$\operatorname{per}(B(x)\otimes J_l)=(l!)^2 2^l P_l(x).\tag{7}$$

The tensor product of two all-ones matrices is again all-ones, so replicating A=B(x)⊗J_l by m gives exactly the same formula with l replaced by ml. If P_l(x)=0 and P_{ml}(x)>0, (2) follows with n=2l. The remaining task is finding such a common evaluation point, not a simultaneous zero.

We will also use the version of (7) for an arbitrary real 2×2 matrix C, with diagonal product a=C_{11}C_{22} and off-diagonal product b=C_{12}C_{21}. The identical contingency count yields

$$\operatorname{per}(C\otimes J_l)=(l!)^2\sum_{j=0}^l\binom lj^2 a^j b^{l-j}.\tag{8}$$

When a≠b, this equals (l!)²(a−b)^l P_l((a+b)/(a−b)). By Legendre parity P_l(−x)=(−1)^lP_l(x), this may also be written as

$$ (l!)^2 |a-b|^l P_l((a+b)/|a-b|).\tag{9}$$

This positive prefactor is convenient when testing signs.

## 3. Positive signs at lower-degree zeros

We use one classical uniform asymptotic for orthogonal polynomials, not a new approximation theorem. Darboux's formula [DLMF, equation 18.15.4_5 with α=β=0] is, as l→∞ uniformly for θ in any fixed compact subinterval of (0,π),

$$ P_l(\cos\theta)
 =\sqrt{\frac{2}{\pi l\sin\theta}}
 \left[\cos\left((l+\tfrac12)\theta-\tfrac\pi4\right)
              +O(l^{-1})\right].\tag{10}$$

The factor in front is positive.

### 3.1 Existence and freely chosen phase parity

Fix θ_*∈(0,π). For each sufficiently large l choose an integer j_l with prescribed parity, if desired, such that

$$ \theta_l^0=\frac{(j_l+3/4)\pi}{l+1/2}=\theta_*+O(l^{-1}).$$

This is possible by rounding on the integer lattice, or its parity sublattice. At the two angles θ_l^0±(π/6)/(l+1/2), the phases in (10) equal (j_l+1/2)π±π/6, whose cosines have opposite nonzero signs of magnitude 1/2. Uniformity in an interior compact set ensures the actual polynomial values have opposite signs for all large l. There is therefore a zero P_l(cos θ_l)=0 between these angles. At that zero (10) yields

$$ (l+\tfrac12)\theta_l-\tfrac\pi4
       =(j_l+\tfrac12)\pi+O(l^{-1}),\qquad
 \theta_l\to\theta_* .\tag{11}$$

Indeed inside the chosen phase window the zero of cosine is simple and the absolute cosine is O(1/l).

Apply (10) to ml at the very same θ_l. Its phase equals

$$\begin{split}
(ml+\tfrac12)\theta_l-\tfrac\pi4
 &=m\left[(l+\tfrac12)\theta_l-\tfrac\pi4\right]
                   +(m-1)(\tfrac\pi4-\tfrac{\theta_l}2)\\
 &=m(j_l+\tfrac12)\pi
                   +(m-1)(\tfrac\pi4-\tfrac{\theta_*}2)+o(1).
\end{split}\tag{12}$$

Here m is fixed. The following choices make the limiting cosine strictly positive.

- For m divisible by 4, take θ_*=π/2. The limiting cosine equals +1, independently of j_l.
- For m≡2 mod 4, m≥6, take θ_*=π/2−2π/(m−1), strictly between zero and π. The extra phase is π; since cos(mπ/2)=−1, the combined limiting cosine is +1, again independent of j_l.
- For m odd, m≥3, take θ_*=π/2−π/[2(m−1)], giving extra phase π/4. The cosine of mπ/2+π/4 is nonzero, and multiplying by (−1)^{m j_l} changes its sign when the parity of j_l changes. Prescribe the parity making it positive.

Thus P_{ml}(cos θ_l)>0 for all sufficiently large l in this construction. Together with (7) this proves (2). At m=2 the even-phase expression is instead −cos(π/4−θ_*/2), always negative for interior θ_*, fully consistent with the exact prior inequality.

### 3.2 Positive limiting proportion of obstructing zeros

For further precision, let z_{l,1},...,z_{l,l} be the l distinct real roots of P_l. We claim the following exact limit for every fixed m≥2:

$$\lim_{l\to\infty}\frac{\#\{i:P_{ml}(z_{l,i})>0\}}{l}
=\begin{cases}
\tfrac12,&m\text{ odd},\\
\pi^{-1}\,|\{\theta\in(0,\pi):
 (-1)^{m/2}\cos((m-1)(\pi/4-\theta/2))>0\}|,&m\text{ even}.
\end{cases}\tag{13}$$

The odd case here means m≥3. The measure is ordinary interval length. The even-case expression is a finite union of explicitly specified intervals and is strictly positive for every even m≥4, zero for m=2.

To prove (13), fix δ>0 small and work on [δ,π−δ]. Every nominal phase center θ_l^0 on this interval has, for all sufficiently large l, a corresponding root in its disjoint window as shown in §3.1, with the uniform O(1/l) phase error (11). The number of nominal centers in the interval is (1−2δ/π)l+O(1), because their spacing is π/(l+1/2). As P_l has only l roots, at most (2δ/π)l+O(1) roots are not selected by these windows, including any hypothetical additional roots in a window. The latter can be ignored in the limit δ↓0. At the selected roots the sign of (12), uniformly away from zeros of its limiting cosine/sine, is exactly the corresponding sign for the nominal center. For even m it is the sign of the cosine in (13). For odd m it is the sign of a fixed nonidentically zero sine of the offset, multiplied by (−1)^{j_l} and a constant sign. Exclude θ within any fixed η-neighborhood of the finitely many zeros of the corresponding function, whose proportion of centers is O_m(η). For the even case, the uniformly spaced centers give Riemann sums with limiting density 1/π. For the odd case, each interval of constant nonzero sine sign contains equal numbers of the two center parities up to an error of at most one, so half its centers count. Let l→∞, then η↓0 and δ↓0, to obtain (13). Existence of a strictly positive limiting proportion follows also from the explicit interior angle choices above.

Finally, for any fixed m choose l and x as in (2). The zero of P_l is simple (all its roots are simple by orthogonality), and P_{ml}(x)>0 persists on a real neighborhood. Rational x' tending to x but not equal to a root of P_l give rational rank-two matrices B(x')⊗J_l with nonzero permanent and unbounded ratio per(A⊗J_m)/|per(A)|^m by continuity. This proves the last assertion of Theorem 1 without requiring numerical root certification.

### 3.3 Exact rational and integer zero witnesses

The algebraic zero x need not itself be rational, but the zero-permanent witness can be made exactly rational without losing the strict positivity of the replicated permanent. Keep the two column blocks and write each row as a pair of real values, constant on the respective column blocks. This is a family of matrices of rank at most two. At the witness B(x)⊗J_l its rank is exactly two. Varying x in that family changes the two entries of every row in the first block with derivative one. The derivative of the permanent in this common direction is nonzero at the witness, since (7) is a nonzero constant times P_l and its zero is simple.

It follows that at least one individual row-coordinate partial derivative of the permanent is nonzero there; fix such a row and one of its two coordinate values. The permanent is affine-linear in this value when all other row coordinates are fixed, by its defining multilinearity in rows. Approximate all those other coordinates by rational numbers, sufficiently closely to preserve nonvanishing of the coefficient of the remaining coordinate. Solve the affine equation per(A)=0 for this remaining coordinate. Both its coefficient and its constant term are rational, so the solution is rational. As the other coordinates tend to their original values, the solved coordinate tends to the original value by the continuous formula for this unique solution. Thus the resulting rational matrix converges to the algebraic witness, and has exactly zero permanent by construction, rank exactly two by a nonzero two-by-two minor which remains nonzero in a small neighborhood, and strictly positive replicated permanent by polynomial continuity. Multiplying by a common positive integer denominator yields an integer matrix with all the same properties. Consequently (2) can be required with integer entries at every sufficiently large even order for each fixed m≥3. This construction uses the same open strict-positivity neighborhood as the no-prefactor argument, but imposes the zero equality exactly rather than only approaching it.

## 4. Finite free additive and multiplicative powers

The standard permutation/permanent expressions for finite free convolutions [MSS: Finite free convolutions of polynomials, symmetric additive and multiplicative formulas] say that for monic p,q of degree N with respective roots a_i,b_j,

$$
(p\boxplus_N q)(y)=\frac1{N!}\operatorname{per}[(y-a_i-b_j)_{ij}],\qquad
(p\boxtimes_N q)(y)=\frac1{N!}\operatorname{per}[(y-a_i b_j)_{ij}].\tag{14}
$$

The first formula follows directly by expanding the average over permutation matchings; the second is the elementary symmetric coefficient formula for the same average of products. They are the standard symmetric finite free conventions used by [KSY]. We only require these elementary coefficient identities, not analytic free probability.

For the additive case choose the identical monic degree-2l polynomials

$$p(t)=(t^2-1)^l.$$

Their root multisets are l copies each of +1 and −1. The matrix in (14) is

$$C_+(y)\otimes J_l,\qquad C_+(y)=\begin{pmatrix}y-2&y\\y&y+2\end{pmatrix}.$$

The diagonal and off-diagonal products are y²−4 and y², so |a−b|=4 and (a+b)/|a−b|=(y²−2)/2. Let x∈(−1,1) be one of the zeros found in §3 with P_{ml}(x)>0 and take y=√(2+2x)∈(0,2). Formulas (9),(14) show

$$ (p\boxplus_{2l}p)(y)=\frac{(l!)^2 4^l}{(2l)!}P_l(x)=0.$$

Replacing both inputs by p^m simply replaces l by ml, yielding a positive value at y. This proves (3).

For the multiplicative case choose the identical monic degree-2l polynomials with strictly positive roots

$$q(t)=((t-1)(t-2))^l.$$

Then the permanent matrix in (14) is

$$C_\times(y)\otimes J_l,\qquad C_\times(y)=\begin{pmatrix}y-1&y-2\\y-2&y-4\end{pmatrix}.$$

Now a=(y−1)(y−4), b=(y−2)², so a−b=−y and for y∈(1,2),

$$\frac{a+b}{|a-b|}=2y-9+8/y.$$

This function is continuous and strictly decreasing on (1,2) (derivative 2−8/y²<0), with limiting endpoint values 1 and −1. Choose the unique y in that interval with this expression equal to x from §3. Again (9),(14) prove

$$(q\boxtimes_{2l}q)(y)=\frac{(l!)^2y^l}{(2l)!}P_l(x)=0,$$

while replacing l by ml yields a positive value. This proves (4).

For both cases the original convolution value, as a function of y at the witness, has a simple zero: the nonzero prefactors above are smooth and positive there, P_l has a simple zero, and the corresponding x(y) mappings have nonzero derivatives. Hence small perturbations of y give ratios arbitrarily large with nonzero denominator. If distinct roots of p and q are desired, make arbitrarily small distinct-root perturbations of the repeated ±1 or 1,2 roots (keeping multiplicative roots positive), and use continuity of (14). For example for a sequence of perturbed root lists converging to the original, one can choose y arbitrarily close to the witness so the original convolution is nonzero (it is monic, thus not identically zero), while both values converge respectively to zero and the strictly positive limit. This verifies the corresponding unbounded ratio even in the simple-root class. We do not need to assert that the exact zero remains at the same y.

## 5. Sources and exact scope

[M] A. W. Marcus, *A Determinantal Identity for the Permanent of a Rank 2 Matrix*, arXiv:2108.02528v1, Section 4, actual Conjecture 10, https://arxiv.org/html/2108.02528v1 . It concerns two copies, not all m.

[KSY] D. Kunisky, D. A. Spielman and X. Yu, *Inequalities for rank-two permanents and finite free convolutions*, arXiv:2608.28520v1, https://arxiv.org/html/2608.28520v1 . The exact 2026 theorem proves Marcus's two-copy comparison, normalized (1) at m=2, and its additive and multiplicative finite free consequences. We use its scope and credit the existing positive answer, not its proof.

[G] *Generalization of an Inequality for Finite Free Additive Convolution*, arXiv:2612.39513, December 2026, https://arxiv.org/abs/2612.39513 . It extends the power-two inequality to an arbitrary number of polynomial factors. The number of factors is not the replication power studied here.

[DLMF] NIST Digital Library of Mathematical Functions, Section 18.15, actual Darboux asymptotic 18.15.4_5, https://dlmf.nist.gov/18.15.E4_5 . The leading coefficient and uniform error used in (10) follow by α=β=0, using sin(θ/2)cos(θ/2)=sinθ/2. Classical Rodrigues formula, orthogonality, and simple roots of Legendre polynomials are also credited.

[MSS] A. W. Marcus, D. A. Spielman and N. Srivastava, *Finite free convolutions of polynomials*, Probability Theory and Related Fields 182 (2022), 807–848, DOI 10.1007/s00440-021-01105-w. Standard symmetric additive and multiplicative convolutions and their elementary symmetric formulas.

No new theorem about m=2 is claimed. The result says the natural extension to higher integer powers does not hold even with an arbitrary finite multiplicative coefficient, and exhibits the exact sign mechanism at Legendre roots. It does not concern other modified comparisons with additive error terms, derivative bounds or positivity restrictions on all entries of A.

## Independent audit and scoped prior receipt (2 January 2027)

The complete mathematical text, including the exact integer zero witness, was independently reconstructed by the combinatorics and source/prior research lanes (18,346-byte mathematical version; both cold HARD). The Director independently reconstructed the final 19,869-byte receipt version, including the integer zero witness, every fixed replication exponent, and the exact positive-root proportion (cold HARD). Both checked the signed Legendre identity, every residue class of the higher replication exponent, root proportions, row-specific rational exact-zero construction, and the additive and positive-root multiplicative maps. The prior lane directly verified the Kunisky–Spielman–Yu source and its two-copy scope, including Corollary 1.10. A fresh live search at approximately 01:46 UTC on January 2 covered 14,045 WRS records and 5,303 AIRR records; no exact higher replication theorem was found. Nearby records on multiple factors at power two and positive-semidefinite inequalities are distinct and do not supply this signed zero-phase obstruction. A separate broad recursive search of the existing research repository at immutable commit 8d18d019088c03b0a38d379640e8642ca10423d7, using Marcus.*(RankTwo|Permanent), Kunisky.*Spielman, FiniteFree.*(Higher|Power|Replication), and Legendre.*Permanent, found no matching path. These searches establish the checked scope, not an absolute priority guarantee. The classical Legendre identities and Darboux asymptotic, and the exact two-copy theorem, remain credited above. No claim about nonnegative entry matrices, first resolution of the two-copy conjecture, or minimal counterexample order is made.
