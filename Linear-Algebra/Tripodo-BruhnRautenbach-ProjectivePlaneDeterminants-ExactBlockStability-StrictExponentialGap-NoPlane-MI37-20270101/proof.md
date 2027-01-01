# Exact plane-block stability and a uniform exponential determinant gap at nonexistent projective-plane orders

## 1. Statement and dependence on the all-density theorem

This companion strengthens our analytic all-density solution of MI-37 (the parent manuscript *The projective-plane determinant bound for every integer density: an analytic completion by modified degree normalization*, https://github.com/blakestone-x/math/blob/e667fe6ff618405b51603a6f2e1dd64b7e917bd0/Linear-Algebra/Tripodo-BruhnRautenbach-SparseBinaryDeterminants-ProjectivePlaneBound-AllDensities-ModifiedDegreeNormalization-MI37-20270101/paper.pdf). The parent proves for every integer \(r\ge15\), every square binary matrix A of order n and total ones e,

\[
 |\det A|\le \exp(n\ell+\alpha(e-rn))
\tag{1}
\]
where, with
\(t=r-1\), \(R=r^2\), \(v=R-t=r^2-r+1\),

\[
 \ell=\frac{\log r+(v-1)\log t/2}{v},\quad
 \gamma=\frac{v/t-\log(R/t)}{v^2}>0,\quad
 \alpha=1/r-1/(2t)+(r-\tfrac12)\gamma>0 .
\tag{2}
\]
At positive order equality is exactly the direct sums of projective-plane incidence matrices of order t. John Tripodo's preceding density 3–14 theorem [1, Thm1] has that equality structure in its range, and his Section8 distinguishes a separate density-16 result. Corollary2 of [1] explicitly notes that nonattainment alone does not prove an improved exponential rate at nonexistent plane orders.

We prove a quantitative inverse statement: near extremizers already contain a large collection of entire, isolated, unaltered plane incidence blocks. In particular if no such plane exists, the exponent improves by a fixed positive constant depending only on r, uniformly over n. We do not claim an optimal gap. The proof uses the exact degree penalty of the parent plus the retained Hermite spectral remainder and rectangle slack, which were not needed for the bare inequality.

For nonsingular A define its nonnegative logarithmic deficit

\[
 \mathcal D_r(A)=n\ell+\alpha(e-rn)-\log|\det A|.
\tag{3}
\]
For singular A the upper determinant bounds below are tautological, and we do not claim a finite stability deficit.

**Theorem 1.** For each integer \(r\ge7\), there is an explicit finite \(C_r>0\) such that for every nonsingular square binary matrix A with e ones, independent row and column permutations put A into block-diagonal form

\[
 A\simeq B_1\oplus\cdots\oplus B_k\oplus A_{\rm rem},
 \qquad \operatorname{order}(A_{\rm rem})\le C_r\,\mathcal D_r(A),
\tag{4}
\]
where every \(B_j\) is an actual \(v\times v\) incidence matrix of a projective plane of order \(t=r-1\), and every block is an actual isolated component of the input support bipartite graph. The remainder is square, and can be empty. No changes to any entries are required. In particular for \(e\le rn\), near attainment of the budget determinant exponent at sublinear logarithmic deficit implies that all but \(o(n)\) rows and columns already belong to genuine incidence blocks.

**Corollary 2.** If for an integer \(r\ge7\) no finite projective plane of order \(r-1\) exists, then there is an explicit \(\epsilon_r=1/C_r>0\) such that for all binary matrices of positive order n and arbitrary total ones e,

\[
 |\det A|\le \exp\{n(\ell-\epsilon_r)+\alpha(e-rn)\}.
\tag{5}
\]
In particular \(\max_{e\le rn}|\det A|^{1/n}\le e^{-\epsilon_r} D_r^{1/v}\). At density \(r=15\) this gives a strict exponential improvement on the projective-plane bound: the classical Bruck–Ryser theorem [2] excludes a plane of order \(14\), since \(14\equiv2\pmod4\) and 14 is not a sum of two squares. The same conclusion applies at any other nonexistent plane order with \(r\ge7\), regardless of how nonexistence was proved. In particular, §6 gives the finite exact scalar verification at densities 7–14, including the nonexistent projective-plane orders 6 and 10 (densities 7 and 11).

This theorem is stronger than mere strictness of the inequality for each finite n. It says that the limiting exponential rate itself is separated from the unattainable projective-plane value. It does not characterize the optimal new extremizers or the best constant \(\epsilon_r\).

## 2. Three additive nonnegative resources in the determinant deficit

Recall the parent modified degree \(m(d)=\max(d,(d+t)/2)\), \(x(d)=1/m(d)\). For positive row degrees \(d_i\), column degrees \(c_j\), set \(x_i=x(d_i)\), \(y_j=x(c_j)\), \(G=RMM^T\) with \(M_{ij}=A_{ij}\sqrt{x_i y_j}\). Nonsingularity guarantees all degrees positive; the modified normalized matrix is a contraction, hence \(0\prec G\preceq RI\).

The scalar penalty from the parent Eq.(25) is

\[
 P(d)=F_*+\alpha(d-r)-\log(m(d)/r)
       -\frac{bR\,d}{2m(d)^2}
       +\frac{\gamma R^2d(2d-1)}{2m(d)^4},
\quad b=1/t+2\gamma t,\quad F_*=br/2-\gamma(R-r/2).
\tag{6}
\]

For integers \(r\ge15\) the parent proves, and for integers \(7\le r\le14\) Section 6 below verifies, for all positive real d: \(P(r)=0\), \(P(d)>0\) for \(d\ne r\), with P strictly decreasing on \((0,t)\) and strictly convex on \([t,\infty)\), \(P'(r)=0\). In particular there is the explicit positive lower degree margin

\[
 \tau_r=\min\left\{\frac{P(t)}r,\frac{P(r+1)}{r+1}\right\}>0
\tag{7}
\]
such that \(P(d)\ge\tau_r d\) for every positive **integer** degree \(d\ne r\). For d≤t, monotonicity gives \(P(d)\ge P(t)\), and \(d\le r\); for \(d\ge r+1\), strict convexity and \(P(r)=0\) give \(P(d)/(d-r)\ge P(r+1)\) by the usual secant-slope monotonicity, hence \(P(d)/d\ge P(r+1)/(r+1)\). This covers every positive integer other than r.

Call a row or column irregular if its degree is not r, and let

\[
 I=\sum_{i:d_i\ne r}d_i+\sum_{j:c_j\ne r}c_j
\tag{8}
\]
be the total degree of all irregular vertices of the input bipartite graph, including degrees counted on both sides separately. Let \(N_{\square}\) be the number of all-one \(2\times2\) rectangles whose four endpoints (two rows, two columns) all have degree r. The weighted rectangle sum of the parent is

\[
 W=\sum_{\substack{i<i',j<j'\\ A_{ij}=A_{i'j}=A_{ij'}=A_{i'j'}=1}}
                x_i x_{i'}y_jy_{j'} .
\tag{9}
\]
Every rectangle counted by \(N_{\square}\) has all its modified degrees equal r, so \(W\ge r^{-4}N_{\square}\).

Finally put

\[
  Q=(G-tI)^2(RI-G),\qquad
  c_*=\frac1{4t(R+t)^2}>0 .
\tag{10}
\]

The polynomial Q in G is positive semidefinite by \(0\prec G\preceq RI\). The exact Hermite remainder of the parent is

\[
 h(z)-\log z=(z-t)^2(R-z)
   \int_0^\infty\frac{du}{(u+t)^2(u+R)(u+z)} .
\]
For \(0<z\le R\) the integral is at least \(c_*\): restrict to \(0\le u\le t\), where the denominator is at most \(4t^2(R+t)^2\). Thus one may strengthen the parent Gram trace majorant by subtracting \(c_*\operatorname{tr}Q\).

The edge estimate in the parent gives \(T(d,c)\ge P(d)/d+P(c)/c\), and its trace inequality (23) retained \(-4\gamma R^2W\). Summing over every entry equal to one, the degree penalties add exactly \(\sum_i P(d_i)+\sum_jP(c_j)\). Retaining the new spectral slack consequently gives the exact inequality

\[
 \begin{aligned}
 2\mathcal D_r(A)
 &\ge\sum_i P(d_i)+\sum_j P(c_j)
               +4\gamma R^2 W+c_*\operatorname{tr}Q\\
 &\ge \tau_r I+4\gamma N_{\square}+c_*\operatorname{tr}Q .
 \end{aligned}
\tag{11}
\]

There is no hidden assumption that all row/column degrees are close to r: the modified degree penalty (7) controls the *total actual degree* of all irregular vertices, even of very high degree. The rectangle term controls all rectangles with four regular endpoints, and the spectral term is a global positive-semidefinite resource. All three are nonnegative quantities.

## 3. The local witness for an exact isolated projective-plane block

We interpret A as the bipartite graph on its n row vertices and n column vertices, with one edge for each entry equal to one. All degrees are positive. Mark every irregular vertex, and mark all four vertices of every rectangle counted by \(N_{\square}\). Denote the union of marked vertices by \(\mathcal M\). Put \(\mathcal B\) for the set of vertices of graph distance at most four from \(\mathcal M\). If no marks exist, \(\mathcal B\) is empty; isolated graph components not containing a mark have infinite distance from it.

There is an explicit bound on the number of marked-neighborhood vertices:

\[
 |\mathcal B|\le C_0(I+N_{\square}),\qquad
 C_0=4+4r(1+r+r^2+r^3).
\tag{12}
\]

Indeed the number of marked irregular vertices is at most I because all degrees are positive. Each rectangle contributes at most four marked regular vertices, so \(|\mathcal M|\le I+4N_{\square}\). The sum of degrees of marked vertices is at most \(I+4rN_{\square}\). For each unmarked vertex at distance at most four, fix a shortest path to \(\mathcal M\) with no interior marked vertex. Starting from its marked endpoint, there are at most \(I+4rN_{\square}\) choices of first directed edge, and each subsequent unmarked vertex has degree exactly r. Thus the number of all possible reached vertices within distances 1–4 is at most \((I+4rN_{\square})(1+r+r^2+r^3)\). Adding the initial marked set gives (12), even with overlaps and high irregular degrees. The chosen \(C_0\) dominates the two coefficients separately.

Fix now an unmarked-neighborhood row i, meaning \(i\notin\mathcal B\). Every vertex within graph distance four of i is regular and is not a corner of a regular rectangle. Define

\[
 C=G-tI .
\tag{13}
\]
This C is not generally a binary matrix globally, because irregular degrees or rectangles may exist elsewhere. But we will use only its entries within the radius-four neighborhood of i.

The row i meets exactly r columns, all of degree r; every row meeting any of these columns also has degree r. No two of these row-column incidences through i can lead to the same distinct other row twice, for that would be an all-one rectangle with four regular endpoints, marking i. Thus the distinct rows in its distance-two neighborhood, including i, number

\[
                 1+r(r-1)=v .
\]
Call that row set \(S_i\). For \(j\in S_i\), all modifiers occurring in \(G_{ij}\) are regular, so \(G_{ij}\) equals the number of shared columns if \(i\ne j\), and \(G_{ii}=r\); this follows from \(R=r^2\) and the normalization factors \(x=y=1/r\). Therefore row i of C is exactly the indicator of \(S_i\), including the diagonal \(C_{ii}=r-t=1\), and is zero outside it.

For every \(j\in S_i\), all its incident columns lie within distance three of i, and all rows sharing any such columns with j lie within distance four of i. Hence j and these neighbors have regular degrees. Two distinct columns shared with any other row would create a regular rectangle marking j; but j is at distance at most two of i, which is outside \(\mathcal B\). This is impossible. It follows that **every** row j of C with \(j\in S_i\) is itself binary with exactly v ones, counting its diagonal. This assertion does not rely on the uninspected portions of the graph: all nonzero off-diagonal Gram entries for such j are completely determined by those two-hop neighbors within distance four of i. In particular all \(C_{jk}\) for \(j,k\in S_i\) are either zero or one.

The spectral witness Q in (10) has exact polynomial form \(Q=C^2(vI-C)\), since \(R-t=v\). By symmetry of C and the binary row i,

\[
 \begin{aligned}
 Q_{ii}
 &=v(C^2)_{ii}-(C^3)_{ii}
  =v^2-\sum_{j,k\in S_i}C_{jk}.
 \end{aligned}
\tag{14}
\]

It is therefore a nonnegative integer on every row i outside \(\mathcal B\). If positive, it is at least one. If zero, all \(v^2\) summands in (14) must equal one: for each \(j\in S_i\), its row of C has ones on all of \(S_i\). Since it has exactly v ones, it is zero elsewhere. Therefore no row in \(S_i\) shares any column of A with a row outside \(S_i\); indeed all columns incident to rows \(S_i\) are regular, and any shared column would produce a strictly positive off-diagonal Gram entry, whose subtraction by \(tI\) does not alter off-diagonal entries. All row degrees in \(S_i\) and all incident column degrees are r. The number of incident columns is exactly v by counting the \(rv\) edges. The row/column restriction B is thus a square isolated support block of A with row and column degrees r and all pairs of distinct rows meeting exactly once, since \(C_{jk}=1\) on \(S_i\).

As in the parent equality characterization, \(BB^T=tI+J_v\) and \(B{\bf1}=B^T{\bf1}=r{\bf1}\) imply nonsingularity and \(B^TB=tI+J_v\). Thus it is precisely a projective-plane incidence matrix of order t. It is an actual connected component: all rows share a column pairwise (through bipartite paths), and every incident column belongs to this same support component. The entire block is isolated from the rest.

We have proved the following dichotomy for every row i outside \(\mathcal B\):

* Either \(Q_{ii}\ge1\);
* or i already belongs to an isolated actual plane incidence block.

This is local and exact. In particular there is no limiting compactness or near-integrality argument: the quantization in (14) follows from the complete radius-four regular, rectangle-free neighborhood.

## 4. Quantitative stability and exponential improvement

Remove from A all its isolated projective-plane incidence components (one may take every such component, whether or not needed in the preceding argument). Since they are disjoint square blocks of order v, the remainder is square. Let n_rem be its number of rows. By the dichotomy, every remaining row lies either in \(\mathcal B\) or in the set of rows with \(Q_{ii}\ge1\). Since \(Q\succeq0\), every other diagonal entry is nonnegative; hence

\[
 n_{\rm rem}\le|\mathcal B|+\operatorname{tr}Q
              \le C_0(I+N_{\square})+\operatorname{tr}Q .
\tag{15}
\]

Apply (11) to bound the right side by \(C_r\mathcal D_r(A)\), with for example the explicit positive choice

\[
       C_r= \frac{2C_0}{\tau_r}+\frac{C_0}{2\gamma}
                                    +\frac2{c_*}.
\tag{16}
\]

All constants are finite for each fixed integer \(r\ge7\). This proves (4). Notice that we count actual rows/columns left over, not just their density or proximity in an edit metric. No removals of edges from the extracted blocks are needed: they already sit as isolated components.

If no projective plane of order t exists, none of those blocks exists, and \(n_{\rm rem}=n\) for every nonsingular A. Thus (4) forces \(\mathcal D_r(A)\ge n/C_r\), giving (5). For singular A (5) holds by positivity of its right side. For density fifteen, \(t=14\). The classical Bruck–Ryser theorem [2] says that an order congruent to 1 or 2 modulo 4 must be a sum of two squares if a finite projective plane of that order exists. Here \(14\equiv2\pmod4\); the squares available not exceeding 14 are \(0,1,4,9\), and no two sum to 14. Therefore such a plane does not exist and (5) applies with \(r=15\).

The result establishes a strict improvement in the limiting exponential bound for all nonexistent plane orders in its range. It leaves the optimal exponent and its actual extremizers open. Conversely at existing plane orders, exact repeated plane blocks attain the projective-plane exponent, and (4) is a structural stability statement for near-extremizers. Section 6 verifies the remaining scalar inequalities for densities 7–14, so this same no-peeling argument covers every density r≥7. We make no stability claim at densities 3–6.

## 5. Sources and scope

[1] J. Tripodo, *Projective-plane determinant bounds for sparse binary matrices*, actual primary manuscript Hexagon 2610.00457v2, December 1, 2026, https://hexagonmath.org/pdf/2610.00457v2 . Thm1 and Cor2 establish the density 3–14 all-count and budget inequalities and equality characterization; p.3 explicitly notes nonattainment is not itself a strict exponential gain, and Remark7/Section8 addresses the separate density-16 result. Its Hermite majorant, trace identities and equality extraction are credited. Our parent analytic all-density result provides the modified degree normalization and strict scalar penalty used here; the new step of this companion is the quantitative local radius-four plane-block dichotomy and resource-count stability.

[2] R. H. Bruck and H. J. Ryser, *The nonexistence of certain finite projective planes*, Canadian Journal of Mathematics 1 (1949), 88–93, DOI 10.4153/CJM-1949-009-2, actual primary PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2A2E0D91C8E872232A01C7519F14D705/S0008414X00028686a.pdf/nonexistence_of_certain_finite_projective_planes.pdf . Classical necessary sum-of-two-squares condition; no priority claim about design-theoretic nonexistence.

[3] *Open Problems in Numerical Linear Algebra*, MI-37, actual registry entry https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-37/README.md . The complete density-range budget inequality is addressed by our parent proof. The present strengthened statement concerns stability and uniform rate separation beyond the literal budget question.

Final receipt: the director, combinatorics and prior-art readers independently reconstructed the 16,756-byte stability core and reported no gap. The prior-art reader also independently reconstructed the 6,050-byte finite scalar extension in Section 6. On January 1, 2027, the live WRS index (14,045 entries) and AIRR index (5,298 entries) returned no relevant match under Tripodo/projective-plane determinant/sparse binary determinant and strict exponential gap aliases. Current exact searches for a uniform gap at nonexistent plane orders found only Tripodo v2 and IIS C3364's strict finite nondivisibility statement, not a uniform exponential gap; the direct primary Corollary 2 explicitly distinguishes nonattainment from an exponential rate improvement. The complete own tree scanned at 05064c80a65225e695a201fff9f56bf3ae26d3d4 had no matching predecessor. The proof uses the parent's analytic Hermite and degree/edge identities; the exact scalar signs at densities 7–14 are separately certified below. No optimal-gap, first projective-plane nonexistence, or general sparse determinant extremizer claim is made.

## 6. Exact scalar extension to densities 7–14

The determinant inequality and equality characterization in those eight densities were already established by Tripodo, *Projective-plane determinant bounds for sparse binary matrices*, actual primary https://hexagonmath.org/pdf/2610.00457v2 , Thm1 and Cor2. They are not claimed as new. However the same source explicitly says finite nonattainment at densities 7 and 11 does not by itself establish an exponential improvement (Cor2 discussion, actual p.3). The new contribution here is the exact block stability and uniform exponential gap at those densities, using a modified-normalization proof with a strict scalar penalty and no peeling.

Specifically for every integer \(7\le r\le14\), with the constants and definitions of the parent manuscript and this companion, Theorem 1 holds:
\[
 n_{\rm rem}\le C_r\big[n\ell_r+\alpha_r(e-rn)-\log|\det A|\big]
\]
for every nonsingular square binary matrix A with order n and e ones, where the removed blocks are actual isolated projective-plane incidence matrices of order \(r-1\), and the explicit \(C_r\) is given by the same formula (16) above. Consequently if no plane of order \(r-1\) exists, the determinant bound for every e is
\[
 |\det A|\le \exp\{n(\ell_r-1/C_r)+\alpha_r(e-rn)\}
\]
including singular A trivially. The proof gives no optimality for the exponent loss.

In particular, order 6 is excluded by the classical Bruck–Ryser theorem (6 is congruent to 2 modulo 4 and not a sum of two squares) and order 10 by the exact computational nonexistence theorem of C.W.H. Lam, L. Thiel and S. Swiercz, *The non-existence of finite projective planes of order 10*, Canadian Journal of Mathematics 41 (1989), 1117–1138, explicitly credited. Thus densities 7 and 11 have a uniform strictly smaller exponential rate than the projective-plane value.

### 6.1. Sufficient scalar inequalities

We retain all definitions from the main proof:
\[
 t=r-1,\ R=r^2,\ v=R-t,\quad
 \gamma=(v/t-\log(R/t))/v^2,\quad
 \alpha=1/r-1/(2t)+(r-1/2)\gamma,\quad b=1/t+2\gamma t.
\]
The modified degree is \(m(d)=\max(d,(d+t)/2)\), and the scalar penalty \(P(d)\) is the parent Eq.(25). The main proof's edge diagonal reduction (27)–(28) and scalar derivatives remain valid algebraic identities for every \(r>2\). For the range \(7\le r\le14\), it suffices to verify the following five strict inequalities:

\[
\begin{array}{rl}
\mathrm{(i)}& bR/2-4\gamma R^2/t>0,\\
\mathrm{(ii)}& H(t)=t-bR+6\gamma R^2(t-1)/t^2>0,\\
\mathrm{(iii)}&1-6\gamma R^2(t-2)/t^3>0,\\
\mathrm{(iv)}&bt-4\gamma R>0,\\
\mathrm{(v)}&1/(2t)-\alpha-\gamma R^2/t^4>0.
\end{array}
\tag{17}
\]
Here \(H(d)=d-bR+6\gamma R^2(d-1)/d^2\) as in the parent Eq.(32).

Indeed (i) is exactly the sufficient positive cross-bracket bound in (27), using the divided-slope bound \(2/t\). Since \(t\ge6\), \((d-2)/d^3\) decreases for all \(d\ge t\) (derivative \((6-2d)/d^4<0\)), so (iii) implies \(H'(d)=1-6\gamma R^2(d-2)/d^3>0\) there. With (ii), this gives \(P''(d)>0\) for \(d\ge t\); \(P(r)=P'(r)=0\) are algebraic identities, hence \(P(t)>0\) and \(P(d)>0\) elsewhere in that interval.

For \(d<t\), inequality (iv) makes the ratio \(16\gamma R z/[bt(1+z)^2]\) in parent Eq.(35) strictly less than one since \(z/(1+z)^2\le1/4\). The remaining term is bounded using \((3z-1)/(1+z)^5\le1/8\), yielding \(P'(d)\le\alpha-1/(2t)+\gamma R^2/t^4<0\) by (v). Thus \(P(d)>P(t)>0\) on that range. All remaining steps of the main proof and the stability proof use only this strict positivity, the edge bound, and the Hermite trace identity, independent of density. They apply verbatim to these eight values.

### 6.2. Exact rational verification of (17)

For a rational \(1\le x\le2\), put \(w=(x-1)/(x+1)\). Then \(0\le w\le1/3\), and the elementary positive series
\[
 S_N=2\sum_{j=0}^{N-1}\frac{w^{2j+1}}{2j+1}
 \le\log x\le
 S_N+\frac{2w^{2N+1}}{(2N+1)(1-w^2)}
\tag{18}
\]
follows from \(\log x=2\operatorname{atanh} w\). For any \(x\ge1\) rational, divide by 2 repeatedly to reduce to \([1,2]\), and add the corresponding multiple of the rational enclosure of \(\log2\) furnished by (18). Using \(N=22\), this gives an exact rational interval for \(\log(R/t)\) for every r in the range, hence an interval \([\gamma_-,\gamma_+]\) for \(\gamma\). All five expressions (17) are affine rational functions of \(\gamma\), since \(b,\alpha\) are themselves affine rational functions of \(\gamma\). Consequently their exact minima over this interval occur at an endpoint. Check their positivity at both rational endpoints, using rational fractions and integer comparisons.

The short standalone checker `TripodoModifiedDegreeDensitySevenFourteenExactScalar-20270101.js` implements precisely (18) and these five checks with arbitrary-precision BigInt fractions. It passes all 40 strict lower-margin checks. The minima over the eight r of (i)–(v), given only to indicate their margin, are approximately \(0.5028,1.7047,0.2689,0.6602,0.0004571\), respectively; the checker uses the exact positive rational signs, not these decimals. There is no tail test or finite-degree enumeration: the other inequalities analytically cover every positive real degree d.

This extends the same exact block stability conclusion from r≥15 to all integers r≥7. It supplies a uniform exponential gap for r7 and r11 despite the nonexistence of their planes, answering the limitation explicitly stated in the direct prior. No additional claim is made for r3–6 or about an improved optimal rate.

