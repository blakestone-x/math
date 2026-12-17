# Independent proof audit: exact cube exponents and two extremal phenomena for generalized arithmetic Kakeya

**December 17, 2026. Verdict: PASS for the stated results.** Reviewed the complete theorem text, SHA-256 **9b44884ff94cfcf5f722a2941883fc32612eeaabc10ce2fb4f555ebb4c6b2ec6**. This is a mathematical review of the argument and its cited inputs, not formal verification, external peer review or an assertion of priority.

### Normalization and transfer

* Checked [Pohoata–Zakharov, (3), Theorems 1–2](https://arxiv.org/pdf/2411.13395v1#page=2). The output here is joint entropy of all \(d\) coordinates of \(Y\), not joint entropy with \(X\); the upper bound for the cube is already given there. Clearing denominators leaves each entropy unchanged. For the scalar test pair \(\{0,1\}\), two independent digit scales make their difference injective in the pair, giving exponent two.
* Checked the pinned [rank-envelope theorem, Theorem 2 and (6)](https://github.com/blakestone-x/math/blob/c08e2e1d675b3438b937eac4b1a1dde09d4d3517/Katz-Tao/rank-envelope-homogenization-3486/theorem.md), SHA-256 16c00cce9ec2b21916e68143bb74b0a98bd5712863743b3411c2721064dcc804. Here the output has codimension one and each test has rank one on its kernel. The maximizing correction is nonnegative by the zero subspace, so dropping it gives (4) for integer input and hence rational input. This step is needed in particular before removing grid scales in §5.
* Concatenating independent words by a common base works with signed digits: after clearing a denominator, take the base larger than the digit diameter for every coordinate and scalar test. Equality mod the base then forces equality of the lowest digits; iterate. Thus entropy vectors add, including conditional entropy as a difference. The cone argument applies to the nonlinear maximum by realization and continuity, not by summing separate maxima.

### Lower endpoint, products and circuits

Summing the \(k\) anchored limits gives \(U=kd\) and each test \(k-1\), proving the asserted exponent lower bound. Balancing with nonnegative amounts \(h_r-h_*\) raises every test to \(h_*+a\) and raises \(U\) by \(da\). At \(\beta=dk/(k-1)\), (4) then gives \((k-1)U/d+V\le kh_*+a=\sum h_r\). The reverse implication uses \(V\ge0\). In the product proof at least one block has entropy per dimension at least the total average. Choosing it first is valid because \(k_2s_1>s_2\); the coefficient of the total after substitution is exactly \((k_1k_2-1)/(d_1+d_2)\). Iteration from segments also proves the cube upper bound.

For circuits the common partial sum, with sign reversed on the complementary side, is a function of each block, so its entropy is bounded by their mutual information. After rescaling, the joint image is the sum-zero hyperplane. Restriction of \(c^\perp\) to it loses precisely the all-ones row, leaving the \(k-2=d\) dual dimensions of the quotient by \(c\). The zero-coefficient subsets therefore give \(d\) joint coordinates recovering \(Y\). The listed opposite-sign pairs have the claimed span in the balanced family; for the second family the \(d\) pairs using the distinguished minus one are independent and the all-ones row adds a dimension. This is a sufficient criterion, not a claimed equivalence.

### Upper endpoint

A split of the basis graph is precisely a partition into complementary row spans. With two independent digit scales, equal outputs require a common shift on all basis entries; it is divisible by \(n\) and has modulus less than \(n\). This gives full entropy of \(Y\), with only \(\log n+O_R(1)\) cost per test.

On a connected tree edge the missing entropy \(\eta\) controls both the pair deficiency relative to \(2M\) and the mutual information with the other basis entries. Subtracting the other entries from the witness conditionally and using data processing gives the unconditioned \(M+\eta\) bound. The output slope in the coordinates \(S,T\) is \(-a_i/a_j\), neither zero nor infinity. Slope one is handled directly. Otherwise [Tao, (1.1), Example 1.2, Theorem 1.3(i)](https://arxiv.org/pdf/2511.15135v1#page=3) gives \(2-\rho\gg1/\log(2+B)\); this uses neither the continuous-limit expression nor any numerical three-slope conjecture. After taking the output as the second coordinate, each test has nonzero first coefficient, and the scalar homogeneous inequality yields the factor \((2\rho-1)/(2-\rho)\) on \(\eta\). The tree recovers all basis entries modulo a common shift, hence \(Y\). For \(M>0\) the rearrangement gives \((d+1)-U/M\ge1/(1+Cd\log(2+B))\); when \(M=0\) the basis is constant. For a full circuit all edges are present and reduced ratio heights are bounded by \(\|c\|_2\).

### Gaussian obstruction and planar classification

The lattice basis \(e_i-e_k\) has Gram matrix \(I+\mathbf 1\mathbf 1^{\mathsf T}\), determinant \(k\). A primitive last column \(c\) is admissible since the gcd of the first \(k-1\) entries is already one. In the new lattice coordinates the first \(d\) coordinates and \(Y\) are bijectively related. Each scalar row is primitive because its value on the lattice ranges over the integers. Thus the grid entropies may use unimodular completions separately for these rows, with no hidden projection-index term. The compactly supported grid limit follows by uniform Riemann sums, and Gaussian truncation by the stated integrable domination. All \(\log n\) terms cancel in (4).

The covariance determinants are \(1/k\) jointly and \(\|c\|_2^2/k\) on the first \(d\) coordinates by the complementary minor identity. The projected scalar variance is \(a=(k-1)/k\). Substitution gives
\[
 \frac{U-dV}{M-V}
     =\frac{(k-1)\log\|c\|_2^2-\log k}{\log(a\|c\|_2^2)}.
\]
The denominator is positive because every coefficient is nonzero. At the lower endpoint the gap from \(d+1\) is \(1/(k-1)\), giving exactly \(\|c\|_2^2\le k^{k-1}a^{k(k-2)}\). For \(k=4\) the right side is \(6561/1024<7\). Thus every absolute coefficient is one, and the zero sum gives two of each sign, hence equal diagonals' midpoints. A collinear triple instead splits off the fourth row, giving exponent three. This proves the minimum and its unique planar affine type. No exact exponent for all nonminimal quadruples or general arithmetic Kakeya solution follows.
