# Every correction order, uniformly over both permutation gaps

## Statement

Let X₊ and X₋ count matches π(i+r)−π(i)=±s in a uniformly random permutation of [n], with arbitrary 1≤r,s<n. Write f=u+v, x=1/n and a_j=(1−jr/n)_+, b_j=(1−js/n)_+. For each fixed M≥0 there are explicit rational polynomials P_0=1,P_1,…,P_M such that
```
E[(1+u)^X₊ (1+v)^X₋] = exp(a_1 b_1 f)
  [ Σ_{t=0}^M n^(−t) P_t(a_1,…,a_{t+1},b_1,…,b_{t+1};u,v)
    + O(n^(−M−1)) ].
```
Uniformity is over all r,s and compact complex u,v. Equivalently use the exact Poisson mean a_1 b_1/(1−1/n) by absorbing the analytic exponential adjustment into the polynomials. Extracting coefficients on two fixed circles of radius >1 after u=z−1,v=w−1 gives the same absolute remainder in total variation for the signed distribution correction. In particular the only possible gap-ratio breakpoints at order t are 1/2,1/3,…,1/(t+1) in either ratio independently. This says where pieces can change, not that a nonzero kink occurs at every potential breakpoint.

[Batch 1112](https://github.com/blakestone-x/math/blob/e0b0fee99e115aa7b44da7445c8d5ba0970e60ac/A110128/step-avoidance-asymptotics-1112/theorem.md) handles every order with r,s fixed; [batch 1117](https://github.com/blakestone-x/math/blob/f45f21398478adab5d87f12c153a9275ad53798c/A110128/uniform-growing-gaps-1117/theorem.md) handles the first order uniformly. Neither is used as a uniform higher-order estimate. This does not close A110128's recurrence problem.

## Exact generating expression and a finite algorithm

Fix maximum length L=M+1 and let Q_r(y) be the rod-placement generating polynomial on the r-step paths, one variable y_l per rod of l edges. Each selected family occupies disjoint vertices (neighboring rods can touch end to end without a gap in their vertex occupancy). Let m=(m_1,…,m_L), B=Σ m_l, k=Σ l m_l, h=k−B, and m!=∏m_l!. For each profile with all lengths ≤L its exact contribution to the joint generating function is
```
m! [y^m]Q_r [y^m]Q_s · (∏_l (u^l+v^l)^{m_l}) / (n)_{k+B}.
```
The two factors correspond to independent vertex-disjoint placements of labeled position and value rods, quotienting label order once. A run cannot change sign inside it since that would repeat a value.

For an ordered list of j interval lengths l₁,…,lⱼ consider each normalized placement of its integer vertex-intervals, with minimum start 0, whose overlap graph H is connected. For j=1 the empty-edge one-vertex graph is connected. Define its weight as
`φ(H)=Σ_{F⊆E(H), F spanning connected} (−1)^|F|`.
Coincident rods are allowed in this logarithm. Its footprint w is the difference between the maximum occupied endpoint and minimum start, so w≤Σ l_i by overlap-connectedness. The group has exactly (n−wr)_+ translates across all r-step paths: choose the initial vertex of the interval support in [1,n−wr]. For each j define the homogeneous polynomial L_(r,j)(z) of degree j by summing `φ(H) a_w z_(l1)…z_(lj)/j!` over these ordered lengths and normalized placements. Then
```
Q_r(z/n)=exp( Σ_{j≥1} n^{1−j} L_(r,j)(z) )
```
as formal z-series, with the analogous b_w for s. This is the connected-graph logarithm: expand the compatibility product on an ordered list of rods as 1 plus the negative overlap indicator for each pair, then decompose every selected graph into connected components and use the exponential formula. This is the classical [hard-core polymer cluster expansion](https://arxiv.org/abs/math-ph/0605041); the footprint translation count is the specialization supplying the moving-gap coefficients.

For the finite algorithm keep h≤M and substitute
```
T_r(z;x)=exp(Σ_{j≥1} x^{j−1} L_(r,j)(z))
```
and T_s in the exact contribution. After scaling the denominator becomes x^h times `∏_{i=0}^{k+B−1}(1−ix)^−1`. Extract powers of x through M. For order t, h≤t and any logarithm block has j−1≤t−h. Its footprint obeys w≤Σ l_i≤j+h≤t+1, so the first t+1 scaled path counts suffice. Only m_1 can still be unbounded. All higher lengths are fixed in any such contribution. The single-rod linear terms give exponentials; a bounded number of single variables are consumed by nonlinear terms. In the resulting sum over m_1 each term has a factor (m_1)_a (m_1)_b / m_1!, from extracting the two exponentials and multiplying m_1!. The index pair a,b measures the singles consumed on the two sides. Expand that product by the number c of shared labels into (m_1)_(a+b−c). Any additional polynomial in m_1 from the denominator factors is likewise expressed using falling factorials and multiplied in this basis. Then sum against the exponential series in a_1 b_1 f, carrying shifted nonnegative exponents. Explicitly, before extra polynomial weights, write m_1=a+b−c+t₀; the two linear weights have exponents b−c+t₀ and a−c+t₀, and f has exponent a+b−c+t₀. This gives an exponential times a polynomial without dividing by a_1 or b_1; extra polynomial weights are treated by the same factorial transform. Hence the procedure is finite even at small a_1 or b_1.

As a quick check L_(r,1)=Σ a_l z_l; the z_1² coefficient of L_(r,2) is −a_1/2−a_2 (coincident or adjacent unit rods). Together with the double run and falling-factor denominator this recovers the first correction in batch 1117. An order-two check useful for independent implementations: z_1³ in L_(r,3) has coefficient a_1/3+2a_2+a_3.

## Uniform convergence and remainder (not just a formal expansion)

For total selected edges k, the absolute total is bounded by (2e² max(1,|u|,|v|))^k/k! as before: choose the position edges, give each image run at most 2n starts, and use (n)_q≥(n/e)^q. Truncate at k≤ceil(log n) with superpolynomially small error. On this range each oriented profile with defect h costs O(n^−h) before its weights and label factorial in the ordered length-list formula. At most 2^k ordered compositions, times exponential weights and 1/B!, suffice for summing all h>M at O(n^−M−1). Thus discarding length>L and h>M is justified.

Uniformly in r,n, the coefficients of L_(r,j) are bounded by an exponential in j for fixed L. Indeed on a single path of N vertices its placement polynomial satisfies P_N=P_(N−1)+Σ_{l+1≤N} y_l P_(N−l−1). On |y_l|≤ε_L, the successive ratios P_N/P_(N−1) lie within 1/2 of 1 by induction: the correction is at most ε_L Σ 2^l. Choose ε_L with that bound at most 1/2. Consistent analytic logarithms are then bounded by O(N) in total. Summing over paths and applying multivariate Cauchy gives O(n C_L^j) on the degree-j coefficients (including the number of monomials if desired). The logarithm block expression therefore extends analytically in x on the needed disks.

For a retained profile, apply Cauchy in each z_i on radius B+1 and in x on radius η/(k+1)^2, with η sufficiently small depending only on L. On these disks both T_r and T_s are bounded by exp(O(B+1)): degree j contributes at most C_L^j (B+1)^j |x|^(j−1). The normalized falling-factor denominator is bounded by exp(O(k²|x|))=O(1). Thus the combined coefficient product, including m!, is at most C^B/B! (adjust constant factor for B=0): the two z circles yield (B+1)^−2B and m!≤B!. Taylor truncation to M−h in x at 1/n is consequently bounded by C^B/B! times O(((k+1)^2/n)^(M−h+1)), then multiply by n^−h and weights. Since h≤M and k=B+h, all fixed polynomial losses are summable. The same bounds let us extend the extracted coefficient sums from k≤ceil(log n) to infinity. This proves the compact-uniform error without assuming the individual paths are long or the Poisson mean is bounded away from zero.

## Checks and provenance

[Node checker](cumulants.cjs) passed 3,094 exact comparisons, using literal labeled multi-path placements and set-partition cumulants on one side and connected spanning subgraphs plus the footprint count on the other, for all n=2…14, all gaps and rod lists of 1–4 rods of lengths up to three. This checks the exact logarithm identity, not every output coefficient or practical running cost. [Spahn–Zeilberger](https://arxiv.org/abs/2211.02550) and [Tauraso](https://arxiv.org/abs/math/0507293) should be credited for the permutation family and earlier fixed-gap results. No exhaustive priority claim.

## The new breakpoint really occurs at each order t≥1

View P_t as a polynomial in the indicated positive-part variables. Its only term containing both a_(t+1) and b_(t+1) is exactly a_(t+1)b_(t+1)(u^(t+1)+v^(t+1)). Indeed a cluster on the r side with footprint t+1 must have j_r+h≥t+1 and similarly j_s+h≥t+1, while h+(j_r−1)+(j_s−1)≤t. These force h=t and j_r=j_s=1. Both single-block occurrences must therefore be the unique rod of t+1 edges; it consumes all defect h. Every other rod is a free single, summing to the extracted leading exponential; there is no denominator correction at this order. The same reasoning excludes higher powers mixed with the opposite highest variable. Thus the mixed one-sided slope jump in the two gap ratios at (1/(t+1),1/(t+1)) is nonzero whenever u^(t+1)+v^(t+1)≠0, e.g. directed avoidance u=−1, v=0. Lower-index positive parts are smooth in that neighborhood; terms having only one of the highest variables cannot produce the double jump. So the claimed hierarchy of possible cut lines is sharp at the newest breakpoint of every order (not merely a bound on where changes can occur).

## Full second-order coefficient

Let \(a=a_1,\ b=b_1,\ c=a_2,\ d=b_2,\ e=a_3,\ g=b_3\), and \(f=u+v,\ p=u^2+v^2,\ q=u^3+v^3\). For the position gap set
\[
 \alpha=-a/2-c,\qquad \beta=-2(c+e),\qquad \gamma=a/3+2c+e;
\]
a bar denotes the same expression on the value side, with \((a,c,e)\) replaced by \((b,d,g)\). With exact mean \(\lambda=ab/(1-1/n)\), the logarithm of the PGF has the compact-uniform expansion
\[
 \log \mathbb E[(1+u)^{X_+}(1+v)^{X_-}]
 =\lambda f+\frac{(2a^2b^2+\alpha b^2+\bar\alpha a^2)f^2+cd\,p}{n}
     +\frac{L_2}{n^2}+O(n^{-3}).
\]
Here, for all sufficiently large \(n\) on any fixed compact polydisk, the analytic log is the one equal to zero at \(u=v=0\). The full polynomial \(L_2\) has just these terms:
\[
\begin{aligned}
 L_2={}&
 [11a^2b^2+6(\alpha b^2+\bar\alpha a^2)+2\alpha\bar\alpha] f^2\\
 &+[\tfrac{28}{3}a^3b^3+8(\alpha ab^3+\bar\alpha a^3b)+4\alpha\bar\alpha ab+\gamma b^3+\bar\gamma a^3] f^3\\
 &+3cd\,p+(6abcd+ac\bar\beta+bd\beta)fp+eg\,q .
\end{aligned}
\]
For the PGF rather than its log, add half the square of the first-order coefficient when expanding the exponential after \(e^{\lambda f}\). At both half gaps, all first-order terms vanish and \(L_2=f^2/16\), agreeing with the separate exact matching formula.

Here \(\alpha,\beta,\gamma\) are respectively the unit-unit pair, mixed unit-double pair, and three-unit connected coefficients. For the mixed pair the four possible overlapping shifts contribute two footprints of length 2 and two of length 3, explaining \(\beta\). The length-three unit footprint is a chain of three distinct overlapping slots; its overlap graph is a path and has connected weight \(1\), explaining the last term of \(\gamma\). For length one three intervals coincide, yielding connected weight \(2\); for length two there are six ordered lists of the two adjacent starts using both starts, each with weight \(2\). Together these give the other terms of \(\gamma\).

For a direct calculation, split by defect \(h\). With \(m\) free singles, the order-two possibilities are:

- \(h=0\): two powers of correction to unit placements and the denominator of length \(2m\).
- \(h=1\): one double, one power of placement correction on either side, and the first denominator correction of length \(2m+3\).
- \(h=2\): either two doubles or one triple, with leading placements and denominator only.

For denominator length \(z\), the first two corrections are \(S_1=\sum_{i<z}i\) and \((S_1^2+\sum_{i<z}i^2)/2\). The extraction in [second-order.py](second-order.py) applies those three rows, uses Newton forward differences for the falling-factorial transform, then takes the logarithm and changes to the exact mean. [check-direct.py](check-direct.py) verifies the signed counting independently by disjoint-run path recursion versus all permutations of sizes 2 to 7, and tests the second-order formula in multiple ratio regimes. Its scaled numerical errors are smoke checks, not proofs of uniformity.
