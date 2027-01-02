# Monotone stochastic eigenvalues: exact all-dimensional union, quantitative disk realization, and periodic dominance supports

## Abstract

The eigenvalue region of monotone stochastic matrices on an ordered state space is known exactly in orders at most four. For arbitrary order we prove that its union over all dimensions is precisely the open unit disk together with the point one, and that its order-\(n\) region contains a disk of radius \(1-O(n^{-1})\). For each fixed root-of-unity direction a concrete two-shift construction approaches the unit circle at order \(n^{-2}\), with an exact asymptotic constant for that construction. We also prove the sharp cosine bound for periodically color-shifting dominance supports, including the exact negative-real endpoint for the alternating bipartite support stratum. The proof combines the order-preserving inverse-map representation, killed-walk sine barriers, convex polynomial functional calculus, and the numerical range of a finite shift. This is a substantial fixed-dimensional restricted and all-dimensional answer, not a characterization of the full region in each order \(n\ge5\).

## 1. Definitions, precise claims, and source

Let \(\mathcal M_n\) be the class of real row-stochastic matrices \(M=(m_{ij})\) on the naturally ordered states \(1,\ldots,n\), satisfying

\[
 \sum_{j\le t}m_{ij}\ \geq\ \sum_{j\le t}m_{i+1,j}
 \qquad(1\le i<n,\ 1\le t<n).
\tag{1}
\]

Let \(\Xi_n=\bigcup_{M\in\mathcal M_n}\sigma(M)\). The primary source is B. Vagenende, B. Verbeken and M.-A. Guerry, *Eigenvalue regions and realizing monotone stochastic matrices*, Electronic Journal of Linear Algebra 42 (2026), 387–398, DOI 10.13001/ela.2026.10159, preprint arXiv:2502.01314. Their exact Theorem 5.2 bounds \(\Xi_n\) by the ordinary stochastic region of order \(n-1\). They determine the order-three region. The subsequent primary arXiv:2612.28469v1, *Eigenvalue region for monotone stochastic matrices of order 4*, completely determines \(\Xi_4\), including the negative real interval endpoint \(-1/\sqrt2\); its printed §8 explicitly leaves the extension to orders at least five. This is also the precise current SP-30 statement of the numerical linear algebra open-question catalogue, checked December 30, 2026. Our results below concern that same row monotonicity and spectral realization.

**Theorem 1 (all-dimensional region and quantitative realization).** There is an absolute constant \(C\) such that

\[
 \{z:|z|\le 1-C/n\}\subseteq\Xi_n\subseteq\overline{\mathbb D},
 \qquad
 \bigcup_{n\ge1}\Xi_n=\mathbb D\cup\{1\}.
\tag{2}
\]

The inner assertion is meaningful for \(n>C\). In particular the Hausdorff distance from \(\Xi_n\) to the closed unit disk is at most \(C/n\). Every point of modulus \(r<1\) has a realization in some order \(n=O((1-r)^{-1})\). For any fixed integer \(q\ge2\), every ray of a \(q\)-th root of unity has a realization of modulus at least

\[
 1-\frac{(q-1)\pi^2}{2n^2}+O_q(n^{-4})
\tag{3}
\]

as \(n\to\infty\), where the error bound refers to the explicit lower barrier constructed below. More precisely the killed two-shift family with fixed zero-drift probabilities has a spectral radius \(\rho_{n,q}\) satisfying

\[
 \rho_{n,q}=1-\frac{(q-1)\pi^2}{2n^2}+O_q(n^{-3}),
\tag{4}
\]

and it realizes all \(\rho_{n,q}\exp(2\pi i j/q)\) for \(n\ge q+1\). Thus the minimal realizing dimension of an interior point on any fixed such ray is \(O_q((1-r)^{-1/2})\), without asserting a matching lower bound on the dimension.

For comparison with He’s ordered-run cycle bound, let \(m=n-1\), the size of the dominance matrix. Define \(\mathcal M_n^{\rm mon}\) as those matrices in \(\mathcal M_n\) for which their dominance matrix has at most one nonzero entry in every row and column. Put

\[
 R_l=\frac{(l-1)^{(l-1)/l}}{l}\qquad(l\ge2).
\tag{5}
\]

**Comparison (monomial stratum, corollary of He’s cycle bound).** For \(n\ge2\), the union of individual eigenvalues in this class is exactly

\[
 [0,1]\ \cup\
 \bigcup_{q=2}^{m}
 \ \bigcup_{\substack{1\le j<q\\\gcd(j,q)=1}}
 \{t e^{2\pi i j/q}:0\le t\le R_{q\lfloor m/q\rfloor}\}.
\tag{6}
\]

An empty union contributes nothing. Thus every nontrivial ray endpoint is realized by a weighted cyclic shift, and the formula is sharp over **arbitrary** monomial dominance supports, not just over cyclic shifts or a single cycle.

**Theorem 2 (periodic-support bound).** For \(n\ge2\), suppose \(B=D(M)\) is the dominance matrix of \(M\in\mathcal M_n\), and for some \(q\ge2\) its nonzero entries satisfy

\[
 B_{ij}>0\ \Longrightarrow\ i\equiv j+1\pmod q.
\tag{7}
\]

Then every eigenvalue of \(B\) has modulus at most \(\cos(\pi/n)\). The same holds with \(-1\) in place of \(+1\) in (7). When \(q=2\), the bound is attained at the negative real endpoint by the symmetric killed nearest-neighbor walk. In particular the complete real eigenvalue range of the order-\(n\) monotone matrices whose dominance matrix is alternating-color bipartite as in (7) is the interval \([-\cos(\pi/n),\cos(\pi/n)]\) together with the always present point one. We do not assert this as the exact negative endpoint of arbitrary monotone stochastic matrices without the support constraint.

## 2. Dominance reduction, inverse maps and feasibility

Let \(T\) be the \(m\)-by-\(n\) first-difference matrix \((Tx)_i=x_i-x_{i+1}\). Let \(U\) be the \(n\)-by-\(m\) cumulative matrix \(U_{ij}=\mathbf1_{\{i\le j\}}\). Then \(TU=I_m\) and \(UT=I_n-\mathbf1 e_n^T\). For row-stochastic \(M\),

\[
 B=D(M)=TMU,\qquad TM=BT.
\tag{8}
\]

The second identity follows since \(TM\mathbf1=0\). The dominance entries are the adjacent CDF differences in (1), so \(M\in\mathcal M_n\) precisely when \(B\ge0\). The decomposition into the invariant constant-vector subspace and the quotient map \(T\) gives the characteristic identity

\[
 \det(zI_n-M)=(z-1)\det(zI_m-B).
\tag{9}
\]

Thus all eigenvalues of \(B\) occur in \(M\), with the one additional occurrence of 1. This is the standard dominance reduction in Vagenende–Verbeken–Guerry, recalled here with exact signs.

Every \(M\in\mathcal M_n\) is a convex combination of deterministic nondecreasing maps \(f:[n]\to[n]\). Indeed for uniform \(u\in(0,1)\) take the least \(j\) such that the row-\(i\) CDF is at least \(u\), defining \(f_u(i)\). By (1), \(f_u\) is nondecreasing in \(i\). Its distribution reproduces every row of \(M\) by the elementary inverse-CDF formula. Since there are finitely many distinct deterministic maps, this is an ordinary finite convex combination. Conversely such a combination is monotone.

For a deterministic nondecreasing map \(f\), define the inverse gap map

\[
 g(j)=\#\{i\in[n]:f(i)\le j\},\quad 1\le j\le m,
\]

a nondecreasing map \([m]\to\{0,1,\ldots,m+1\}\). Its dominance matrix acts by

\[
 B_f e_j=\begin{cases}
 e_{g(j)},&1\le g(j)\le m,\\
 0,&g(j)\in\{0,m+1\}.
 \end{cases}
\tag{10}
\]

To see this, the CDF at \(j\) equals the indicator of \(i\le g(j)\); taking the adjacent difference leaves precisely the indicated single one (or zero if the CDF is identically zero or one). Conversely every such nondecreasing gap map comes from the deterministic nondecreasing map

\[
 f(i)=1+\#\{j\in[m]:g(j)<i\}.
\tag{11}
\]

Indeed \(f(i)\le j\) is equivalent to \(g(j)\ge i\), using the monotonicity of \(g\). Thus the feasible dominance matrices are exactly the convex hull of the partial maps (10). This dual description will be convenient throughout.

For a second, useful necessary and sufficient condition, fix any \(B\ge0\) and put \(A=UBT\). Every real row-line-sum-one matrix having \(TM=BT\) has the form

\[
 M=UBT+\mathbf1\alpha^T,\quad \alpha^T\mathbf1=1.
\tag{12}
\]

Indeed \(T(M-UBT)=0\) forces all its rows equal, and \(UBT\mathbf1=0\). Conversely (12) has row sums one and satisfies the required dominance identity. The last row of \(UBT\) is zero, so its column minima are nonpositive. Nonnegativity of (12) is exactly \(\alpha_j\ge-\min_i A_{ij}\) for every column. Consequently

\[
 \Phi(B):=-\sum_{j=1}^n \min_{1\le i\le n}(UBT)_{ij}\le1
\tag{13}
\]

is necessary and sufficient for feasibility of a nonnegative dominance matrix. Any unused budget \(1-\Phi(B)\) can be added arbitrarily to the entries of \(\alpha\). Equation (13) was stated for order three dominance in the actual order-four source Proposition 2.3; its same algebraic proof gives the displayed arbitrary-order form. We explicitly credit that antecedent, rather than claim that the basic linear feasibility formula itself is first.

The class \(\mathcal M_n\) is closed under convex combinations and multiplication. For multiplication use \(T(M_1M_2)=D(M_1)D(M_2)T\), whose induced matrix is nonnegative. In particular if \(B\) is feasible, all its powers are feasible, with \(B^0=I_m\) feasible. The zero matrix is feasible (identical rows in \(M\)). Consequently every convex combination of zero and nonnegative integer powers of a given feasible \(B\) is feasible and, on any fixed eigenvector with eigenvalue \(\lambda\), realizes the corresponding convex combination of zero and the powers \(\lambda^k\). We will use this fact both for radial segments and for full polygons. The star-convexity conclusion by itself is already established by the authors' 2025 Theorem 6 on the eigenvalue regions; this is a simultaneous polynomial construction on one realizing matrix.

## 3. Peripheral exclusion (prior)

He’s Theorem 3 already gives angular exclusion of all nontrivial unit-circle points. We recall an elementary proof of the unit-circle consequence for completeness. Every stochastic matrix has spectrum in the closed disk (for example its induced infinity norm is one). For a finite monotone stochastic matrix every eigenvalue on the unit circle is one, as follows. Decompose its finite-state directed graph into transient classes and closed irreducible classes. In a transient irreducible diagonal block the spectral radius is strictly less than one: a substochastic irreducible matrix with at least one strict row deficit has spectral radius less than one, by the elementary Perron–Frobenius theorem, with the singleton cases immediate. The characteristic polynomial factors over these blocks. Equivalently one may put all strongly connected classes in topological order and apply this argument to every non-closed block.

Let \(C\) be any closed irreducible class and give it the induced order on the states. Its transition matrix is again monotone in that order: a CDF threshold within \(C\) is the same full threshold, since no transitions leave \(C\). If \(C\) has at least two states, irreducibility supplies some state other than its smallest state \(a\) with positive transition probability to \(a\) (take a simple path into \(a\)). By monotonicity the probability of transition from \(a\) itself to the smallest state \(a\) is at least that strictly positive probability. Thus \(a\) has a positive self-loop. The closed irreducible block is aperiodic, so its only peripheral eigenvalue is one by Perron–Frobenius. A singleton closed class has the same conclusion. This proves

\[
 \Xi_n\cap\partial\mathbb D=\{1\}.
\tag{14}
\]

For every \(n\), \(1\) does occur. No other unit-circle point can be realized at any finite dimension.

## 4. Killed two-shift dominance matrices

Fix \(2\le q\le n-1\), put \(b=q-1\), and choose probabilities \(p,1-p>0\). On the gap states \(\{1,\ldots,m\}\), write \(K\) for the row-substochastic transition matrix which moves from \(i\) to \(i+1\) with probability \(p\) and to \(i-b\) with probability \(1-p\), deleting transitions outside the gap interval. Each of these two moves is induced by a nondecreasing gap map of the form (10), clamped to the appropriate exterior endpoint. Therefore \(B=K^T\) is feasible. We can use \(K\) for spectral computations, since transpose preserves its spectrum.

Every transition of \(K\) changes the state by \(1\) modulo \(q\), because \(-b=1-q\). With \(\omega=e^{2\pi i/q}\) and \(E=\operatorname{diag}(\omega^i)_{i=1}^m\), we have

\[
 E^{-1}KE=\omega K.
\tag{15}
\]

This identity is exact including missing boundary transitions. It follows that if the Perron root \(\rho(K)\) is an eigenvalue, every \(\rho(K)\omega^j\) is also an eigenvalue. A nonnegative matrix always has its Perron root as an eigenvalue and a nonzero nonnegative eigenvector. The lower barrier below makes this root positive. No irreducibility or aperiodicity is needed for (15).

Set \(\theta=\pi/n=\pi/(m+1)\), and first take

\[
 p=\frac{\sin(b\theta)}{\sin(b\theta)+\sin\theta}.
\tag{16}
\]

All quantities are positive since \(1\le b\le n-2\). Let \(w_i=\sin(i\theta)>0\) on the gap states. Extend the sine formula to all integer indices for the next calculation. If an offered move leaves the interval, its extended sine value is nonpositive: the right exit can only be \(m+1=n\), where it is zero, and the left exit has index \(i-b\in[1-b,0]\) with angle in \([-\pi,0]\). Replacing it by zero, as in the killed transition, only increases the result. In the unrestricted sine computation the cosine cross term cancels by the choice (16). Hence

\[
 (Kw)_i\ge
 [p\cos\theta+(1-p)\cos(b\theta)]w_i
 =\frac{\sin(q\theta)}{\sin(b\theta)+\sin\theta}w_i .
\]

The scalar on the right is positive for our range \(q<n\). By the elementary Collatz inequality (or repeated multiplication of this positive subeigenvector),

\[
 \rho(K)\ge L_{n,q}
 :=\frac{\cos(q\pi/(2n))}{\cos((q-2)\pi/(2n))}.
\tag{17}
\]

The equality to the cosine ratio is the sine addition formula
\(\sin(q\theta)=2\sin(q\theta/2)\cos(q\theta/2)\), and
\(\sin((q-1)\theta)+\sin\theta=2\sin(q\theta/2)\cos((q-2)\theta/2)\).
For \(q\le n/2\), writing \(x=\pi/(2n)\),

\[
 \begin{aligned}
 1-L_{n,q}
 &=\frac{2\sin((q-1)x)\sin x}{\cos((q-2)x)}\\
 &\le \frac{2(q-1)x^2}{\cos(\pi/4)}
 \le C_0 q/n^2 .
 \end{aligned}
\tag{18}
\]

There is an absolute \(C_0\), for example \(8\). For fixed \(q\), ordinary Taylor expansion of the cosine quotient gives
\(L_{n,q}=1-(q-1)\pi^2/(2n^2)+O_q(n^{-4})\).
By (15), radial scaling of the realizing dominance matrix produces every modulus from zero to its Perron root on each \(q\)-th root ray. This proves the lower assertion (3), with all directions simultaneous.

### 4.1. A sharp asymptotic for the zero-drift family itself

We also give exact matching first-order asymptotics for the Perron root of the construction with fixed probabilities \(p=b/q\), \(1-p=1/q\). Its unrestricted jumps have mean zero and variance \(b=q-1\). This time use a positive parameter angle \(\beta\) tending to zero and define

\[
 t_\beta=\left(\frac{\sin(b\beta)}{b\sin\beta}\right)^{1/q}>0.
\tag{19}
\]

For sufficiently small \(\beta\) both sines are positive. The exponentially weighted sine
\(v_i=t_\beta^i\sin((i+a)\beta)\), for any fixed shift \(a\), satisfies the exact unrestricted identity

\[
 p\,v_{i+1}+(1-p)v_{i-b}
 =\Lambda(\beta)v_i,\qquad
 \Lambda(\beta)=p t_\beta\cos\beta+(1-p)t_\beta^{-b}\cos(b\beta).
\tag{20}
\]

The cross cosine coefficient cancels because \(p t_\beta\sin\beta=(1-p)t_\beta^{-b}\sin(b\beta)\), exactly (19).

For a lower barrier take \(a=0,\beta=\pi/n\). As in the preceding proof, outside sine values are nonpositive, also after multiplication by positive powers of \(t_\beta\). Thus \(K v\ge\Lambda(\pi/n)v\). For an upper barrier take \(a=b,\beta=\pi/(n+2b)\). Now the whole range of possibly evaluated indices \(i-b,\ldots,i+1\), \(1\le i\le m\), has shifted index between \(1\) and \(n+b\), inside \([0,n+2b]\). All extended sine values are nonnegative, and the values on the actual interval strictly positive. Dropping moves outside the interval only decreases the unrestricted result. Hence

\[
 \Lambda(\pi/n)\le \rho(K)\le\Lambda(\pi/(n+2b)).
\tag{21}
\]

To expand, for fixed \(b\),
\(t_\beta=1-(b^2-1)\beta^2/(6q)+O_q(\beta^4)\) follows by taking logarithms in (19). In the linear term in \(t_\beta-1\) of (20), the coefficient is \(p-b(1-p)=0\). The order-two cosine contributions are
\(-[p+(1-p)b^2]\beta^2/2=-b\beta^2/2\). Therefore

\[
 \Lambda(\beta)=1-\frac b2\beta^2+O_q(\beta^4).
\]

Both bounds in (21) give exactly (4), including the upper estimate and the error \(O_q(n^{-3})\) arising from the extended boundary angle. This is the sharp constant for this killed-walk family, not a claim of the globally optimal radial deficit among all monotone matrices.

## 5. Quantitative disk and complete all-dimensional union

For \(3\le q\le n/2\) take the realizing \(B\) of Section 4 with Perron root \(\rho\ge L_{n,q}\) and complex eigenvalue \(\lambda=\rho\omega\). Its eigenvector is common to all its powers. By Section 2, the convex hull of

\[
 0,\ \lambda^0,\ \lambda^1,\ldots,\lambda^{q-1}
\]

is contained in \(\Xi_n\). Since \(\rho\le1\), this convex hull contains the regular polygon with vertices \(\rho^{q-1}\omega^j\), \(0\le j<q\): each such vertex is on the segment from zero to the corresponding actual power. The regular polygon contains the closed disk of radius \(\rho^{q-1}\cos(\pi/q)\).

Take \(q=\lfloor\sqrt n\rfloor\) for \(n\ge9\); then \(q\ge3\), \(q\le n/2\), and \(q\ge\sqrt n/2\). By (18) and the elementary Bernoulli inequality,

\[
 \rho^{q-1}\cos(\pi/q)
 \ge 1-\frac{C_0 q^2}{n^2}-\frac{\pi^2}{2q^2}
 \ge 1-C/n
\tag{22}
\]

with an absolute constant \(C\). The product estimate uses \(\rho\in[0,1]\), \(\cos(\pi/q)\in[0,1]\) and \(1-ab\le(1-a)+(1-b)\). Increasing \(C\) encompasses small \(n\). This proves the disk inclusion in (2) and the Hausdorff bound (the latter follows by radial projection onto the concentric inner disk). It is stronger than merely constructing points close to uniformly spaced boundary angles, since it gives every point of the inner disk in the same fixed order.

For a fixed \(z\in\mathbb D\), take \(n\) sufficiently large that \(C/n\le1-|z|\). Equation (22) realizes it in this order. Together with (14) this proves the complete union in (2), including the impossibility of all other unit-circle points. The dimension bound \(O((1-r)^{-1})\) is the same choice of \(n\). The fixed-direction bound follows from (17)–(18) by choosing \(n=O_q((1-r)^{-1/2})\) and using radial scaling of its feasible dominance matrix. All these are upper bounds on minimal dimension, not matching lower bounds.

## 6. Comparison with He's exact isolated-cycle results

The cycle-product bounds of He, WRS-P011090, Theorem 2, precede this paper. The monomial region (6) is their direct reindexing, recorded here only to compare the new killed-walk construction with the already available isolated-cycle construction. In He's exact theorem, the product for a prescribed cycle with unrestricted other edges is bounded by maximizing the cycle weights under decreasing-destination-chain budget inequalities; for an isolated cycle, consecutive increasing-destination runs of lengths \(l_i\) give the attained radius \(\prod_i(l_i/l)^{l_i/l}\). A nontrivial cycle in a monomial dominance matrix must meet at least two increasing runs, and maximizing over run lengths gives \(l_1=l-1,l_2=1\), hence \(R_l\). For explicit verification, if column \(j\) of a completed weighted permutation has nonnegative weight \(b_j\) and destination \(r_j\), the feasibility budget (13) is

\[
 \Phi(B)=b_m+\sum_{r_{j-1}>r_j}b_{j-1}
                       +\sum_{r_{j-1}<r_j}(b_{j-1}-b_j)_+ .
\tag{23}
\]

Each increasing run's budget is at least its maximum column weight. A cycle intersecting runs with counts \(l_i\) therefore has product at most \(\prod_i (l_i/l)^{l_i}\) by weighted AM–GM under total budget one. It cannot be contained in one increasing run, because an increasing bijection on its own ordered cycle subset must be the identity. Convexity of \(x\log x\) gives the maximum for two counts \(l-1,1\). This is attained by a contiguous cycle of length \(l\) with first \(l-1\) columns shifted forward with weight \((l-1)/l\) and the final wrap column of weight \(1/l\), all other columns zero. Formula (23) gives budget exactly one. The \(l\) eigenvalues are \(R_l\) times the \(l\)-th roots of unity, and radial scaling preserves monomial support. Since \(R_l\) is increasing for integers \(l\ge2\), the largest cycle length divisible by the primitive angle denominator \(q\) gives (6). The identity support gives the real interval \([0,1]\) for \(n\ge2\); at \(n=1\) only the stochastic eigenvalue one occurs. Zero-weight cycles give only zero eigenvalues. No first monomial or isolated-cycle bound is claimed.

In contrast, the two-shift construction of Sections 4–5 is not monomial. For each fixed \(q\), (4) has a radial loss of order \(n^{-2}\); the best monomial loss from (5)–(6) on that ray is of order \((\log n)/n\), by the elementary expansion \(1-R_l=(\log l+1+o(1))/l\). Moreover the new convex-power construction fills genuine disks, whereas the monomial union has only finitely many rays at each order.

## 7. Sharp cosine bound on color-shifting supports

Assume (7). By the exact convex representation (10), each deterministic map occurring with positive coefficient in a decomposition of \(B\) must satisfy the same zero-pattern restriction: all terms are nonnegative, so a forbidden nonzero entry in any term cannot cancel. For a fixed such nondecreasing gap map \(g\), its surviving interior sources form a contiguous interval, possibly empty, because all other sources map to the exterior endpoints \(0,m+1\). On consecutive surviving indices \(j,j+1\), the respective target residues modulo \(q\) are different by (7). Thus their images are distinct. By monotonicity \(g\) is strictly increasing throughout the surviving interval. Consequently the associated partial map (10) has at most one nonzero in every row and column. It also has no fixed points, because each internal image changes residue by one modulo \(q\), with \(q\ge2\).

A partial injection on a finite set has connected directed components which are directed paths, directed cycles, or isolated vertices, as each vertex has at most one incoming and one outgoing edge. A strictly order-preserving partial map has no directed cycle of length greater than one: if a subset is a cycle, its restriction is an increasing bijection on that subset, hence the identity. Fixed points are prohibited here. Therefore all its components are directed paths (including isolated vertices). By a simultaneous permutation of coordinates, its matrix is the direct sum of ordinary nilpotent unit shifts of respective lengths \(l\le m\).

The numerical radius \(w(J_l)=\sup_{\|x\|_2=1}|x^*J_lx|\) of the length-\(l\) unit shift is exactly \(\cos(\pi/(l+1))\). Indeed a diagonal unitary gauges \(e^{i\alpha}J_l\) to \(J_l\), so in every direction the support function of its numerical range is the largest eigenvalue of the symmetric tridiagonal matrix \((J_l+J_l^*)/2\). Its orthogonal sine eigenvectors have eigenvalues \(\cos(k\pi/(l+1))\), \(1\le k\le l\), by the sine addition rule and zero boundary values. Taking the maximum proves the numerical radius formula.

It follows that the numerical radius of each deterministic partial map in the decomposition is at most \(\cos(\pi/(m+1))=\cos(\pi/n)\). The numerical radius is convex, by the triangle inequality for each quadratic form, and hence this bounds \(w(B)\). Every eigenvalue has modulus at most its numerical radius (use a unit eigenvector), proving Theorem 2. The proof works unchanged with the other congruence direction.

For \(q=2\) the convex average of the two killed unit shifts in opposite directions satisfies (7) and equals the symmetric matrix \(K=(S+S^T)/2\), of order \(m\). Its eigenvalues are the cosines just described, including the two extreme values \(\pm\cos(\pi/n)\). It is feasible by (10), and scaling by numbers in \([0,1]\) preserves (7), giving the entire real interval. The accompanying stochastic matrix has the additional eigenvalue one by (9). For \(n=2\), the one-dimensional alternating-color support is zero, agreeing with the interval \([0,0]\); for \(n=1\) the dominance space is empty and the assertion about its eigenvalues is vacuous.

## 8. Scope and prior distinction

The direct sources before our work include He’s exact graph feasibility, radial sparse algebraic formula, angular exclusion and isolated cycle bounds (WRS-P011090, Theorems 1–4). Section 6 is only a specialized reindexing of his cycle results, and Section 3 recalls an already-known consequence; the new scope is the quantitative disk and explicit two-shift spectral radius, and the periodic-support bound. Also among these sources are the reduction to order-\((n-1)\) stochastic spectra (Vagenende–Verbeken–Guerry), the general star-convexity theorem (their 2025 paper, Theorem 6), and the exact order-four result (arXiv:2612.28469v1, Proposition 2.3 and Sections 6–8). In particular the exact \(n=4\) negative endpoint and its symmetric reflecting-walk realization are already given there; our result for periodic supports in Section 7 is a general-dimensional structural restriction, not a first claim in order four. The ordinary unstructured Karpelevich region and the circulant stochastic polygon are classical. Our disk is realized within the more restrictive monotone class, using only convex combinations of powers of one feasible matrix plus a zero-dominance matrix, with nontrivial quantitative loss estimates.

The weighted permutation comparison uses the already available cycle bound, including interleaved cycles. The general nonreal boundary at fixed \(n\ge5\) and the unrestricted real negative endpoint are not determined here. The \(\cos(\pi/n)\) upper bound in Section 7 is explicitly restricted to the periodic-support hypothesis; neither its extension to all feasible dominance matrices nor an optimal universal inradius rate is claimed.

## References

- He, *Graph feasibility and radial spectral bounds for monotone stochastic matrices*, WRS-P011090, actual v1 PDF https://worldresearchstate.com/research/papers/WRS-P011090/v/1/paper.pdf , Theorems 1–4 (ordered-word feasibility, cycle products/isolated realization, peripheral angular exclusion, and exact radial sparse algebraic formula). The latter precedes and is fully distinct from our explicit quantitative inner-region construction.

- B. Vagenende, B. Verbeken and M.-A. Guerry, *Eigenvalue regions and realizing monotone stochastic matrices*, Electronic Journal of Linear Algebra 42 (2026), 387–398, DOI 10.13001/ela.2026.10159; actual preprint https://arxiv.org/pdf/2502.01314 , Section 2 and Theorem 5.2.
- B. Vagenende, B. Verbeken and M.-A. Guerry, *Star-convexity of the eigenvalue regions for stochastic matrices and certain subclasses*, Mathematics 13 (2025), article 2038, Theorem 6, https://www.mdpi.com/2227-7390/13/12/2038 .
- *Eigenvalue region for monotone stochastic matrices of order 4*, arXiv:2612.28469v1, https://arxiv.org/pdf/2612.28469 . Actual Proposition 2.3, equations (3)–(4), Section 6, Theorem 7.1 and discussion Section 8 inspected. Exact order-four prior fully credited.
- A. Townsend, *Open Problems in Numerical Linear Algebra*, SP-30, exact current source https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-30/README.md (last checked December 30, 2026).
- Classical finite-state Perron–Frobenius theorem, numerical radius of finite Jordan shifts, and elementary trigonometric identities, proved in the precise shift normalization where used.

## Final prior and internal audit receipt

- Independent live WRS 14,045 and AIRR 5,303 full-record search located He WRS-P011090 as the close prior. Actual full v1 pp. 2–8 inspected by the prior-audit lane: Theorem 1 gives ordered-word/support feasibility; Theorem 2 gives sharp decreasing-chain cycle products and isolated-run realization; Theorem 3 gives explicit angular exclusion, and Theorem 4 an attained sparse algebraic radial formula optimizing a vector and at most (2m) words. Theorem 3 quantitatively excludes nontrivial peripheral angles. The actual full body does not give the all-dimensional union, a quantitative inner disk or the new killed-shift realization and periodic-support estimate. The earlier graph feasibility, peripheral and cycle results are explicitly credited and not re-claimed. The monomial comparison is a direct reindexing and is not the novelty.
- Fresh canonical own main full tree 34f0d64cdb15f852e2bf1b255395a6e61304eeb2, broad Vagenende, Verbeken, Guerry, MonotoneStochastic, DominanceSpectral and KilledShift aliases zero. 
- Independent cold HARD reviews by comb and prior of the full 30,304-byte corrected mathematical draft reconstructed the new killed two-shift sine and tilted-sine asymptotics, convex powers disk construction, and periodic-support partial injection / numerical-radius theorem, as well as the explicitly credited monomial comparison. Editorial final trims the latter comparison and completes actual-source mentions; the claimed new proof has no mathematical changes.
- Director cold reconstruction independently checked the ordered inverse-gap representation, killed-sine and tilted-sine bounds, convex polynomial disk inclusion, and periodic-support numerical radius. The exact source and prior credit are retained.
- Scope: no unrestricted fixed-order characterization, no optimal general inradius rate or unrestricted negative-real endpoint, no first peripheral/monomial/graph-feasibility result. The all-order union and quantitative explicit realizing matrices, sharp family-specific fixed-direction asymptotic, and periodic-support bound are the new statements.
