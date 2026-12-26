# Exact planar range–diffusion identity for molecular spiders and general reversible finite-shape Markov walks

26 December 2026. Two independent cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: ae089267bb9154aa6bdc9f1c6012c34e3fd164e70494dd8bb7bfbe08316c3a68. Priority remains provisional; no external peer review or complete formal verification claimed. Primary T. Antal and P. L. Krapivsky, Molecular spiders on a plane, PRE85 (2012) 061927, DOI10.1103/PhysRevE.85.061927, arXiv:1204.6429v2. Section II.B, printed p4 (physical PDF p4), after Table II, explicitly proposes \(A=4\pi D\) for the memory-free multi-legged square (von Neumann) model, with simulated coefficients slightly different. Here \(A=\lim_{t\to\infty}\mathbb E R_t\log t/t\), \(R_t\) number of distinct lattice sites ever occupied by at least one leg, \(D=\lim E|X_t-X_0|^2/(4t)\) physical center diffusion. This result establishes the identity for every admissible integer cube span \(S\), all leg counts including immobile cases, and every initial configuration. It also covers every Euclidean bipedal span, and more generally every finite-shape reversible planar walker with full translation group. This is a distinct conjecture in the same paper as the large-span Eq21 theorem and forms a companion to our stationary large-span proof. Unlike the latter, the present cube result needs and proves full actual irreducibility for all mobile leg counts. No memory-bearing substrate rates, no all-Euclidean regimes beyond bipedal and the stated full-translation criterion, no claims of experimental validation.

Material prior, explicitly credited: P. Nándori, Number of Distinct Sites Visited by a Random Walk with Internal States, arXiv:1603.07585v1, Section4 Theorems6,7,8 and the matrix local-limit/renewal method. The mean anchor range coefficient \(2\pi\sqrt{\det\Sigma}\,n/\log n\) and weak/strong LLN for discrete-time internal-state walks are prior, not new. Earlier multistate range/return results by Roerdink–Shuler (cited e.g. Roerdink 1985 J.Appl.Prob. paper https://www.cs.rug.nl/~roe/publications/CorrRandomWalk-JAPR1985.pdf and references in Nándori), and classical Dvoretzky–Erdős, are prior. Standard local-limit/Bloch analyses of periodic graphs also prior (e.g. Kotani–Sunada, random walks on periodic graphs). Here the physical range is the union of all occupied leg-offset sites, not the number of lifted configurations visited, nor just the anchor range. We prove it directly by a finite marked-target occupation identity; exact mobile shape connectivity and translation claims are also specific to the source model. No priority claim for abstract anchor range result. Conventional exact source/title/A=4πD searches found source and adjacent periodic/internal-state range results but no identical rigorous source-model proof. Live exact source 1204.6429 was absent before this program and latest pre-freeze check remained zero. Comprehensive recent archive gate unavailable; provisional priority only.

## 1. General finite-shape theorem

Let \((Z_t,I_t)\) be a continuous-time Markov chain on \(\mathbb Z^2\times\mathcal I\), \(\mathcal I\) finite, with transitions \((z,i)\to(z+a,j)\) at rates \(q_{ij}(a)\ge0\), finitely many increments, uniformly bounded total rate, and \(q_{ij}(a)=q_{ji}(-a)\) (or more generally \(\pi_i q_{ij}(a)=\pi_j q_{ji}(-a)\) for strictly positive probability vector \(\pi\) on \(\mathcal I\)). Assume the actual lifted chain is irreducible: finite internal graph connected, and the displacement group of closed walks in the internal graph is all \(\mathbb Z^2\). The latter means for any two actual positions with same shape there exists a path of positive-rate moves between them, including possible multiedges and nonzero-displacement shape loops. These assumptions imply actual irreducibility by first following any internal path, then adjusting displacement with a closed walk. In continuous time no discrete parity assumption is needed.

For each shape i fix a nonempty finite set \(A_i\subset\mathbb Z^2\) of marked offsets. Let
\[
 R_t=\left|\bigcup_{0\le s\le t}(Z_s+A_{I_s})\right| .
\]
Let \(\mathsf D=\lim_{t\to\infty}E[(Z_t-Z_0)(Z_t-Z_0)^T]/(2t)\) denote the 2×2 diffusion tensor. Existence, independence of initial finite type and positive definiteness proved below. Then, uniformly over initial type i (and arbitrary spatial start by translation invariance),
\[
 \boxed{\ \mathbb E R_t\sim 4\pi\sqrt{\det\mathsf D}\,\frac{t}{\log t},\qquad
          \frac{\log t}{t}R_t\longrightarrow 4\pi\sqrt{\det\mathsf D}
          \quad\hbox{in }L^p,\quad 1\le p<\infty.\ } \tag{1}
\]
When \(\mathsf D=D I_2\), this is the claimed \(A=4\pi D\). A bounded type-dependent spatial correction \(Z_t\mapsto Z_t+b(I_t)\) does not change \(\mathsf D\); the physical center of a finite-shape spider is exactly such a correction. Nonempty offset sets may vary in cardinality; no one-site projection assumption.

## 2. Local-limit calculation for the actual lifted walk

Here is a self-contained finite-dimensional justification of the needed local CLT, avoiding application of a theorem with mismatched lattice assumptions. Define the Fourier generator acting on finite type vectors,
\[
 Q(\xi)f(i)=\sum_{j,a}q_{ij}(a)\big(e^{i\xi\cdot a}f(j)-f(i)\big),
 \qquad \xi\in[-\pi,\pi]^2.
\]
Do not omit \(i=j,a\ne0\) terms. This matrix is Hermitian in the \(\pi\)-weighted inner product by detailed balance, with
\[
 -\langle f,Q(\xi)f\rangle_\pi
  =\frac12\sum_{i,j,a}\pi_i q_{ij}(a)|e^{i\xi\cdot a}f(j)-f(i)|^2.\tag{2}
\]
At zero it is the irreducible finite type generator with a simple zero eigenvalue and constant eigenvector. Other eigenvalues strictly negative (if only one type there are none). Finite-dimensional analytic perturbation yields a real analytic simple top eigenvalue \(\lambda(\xi)\) near zero, and spectral projection \(\mathcal P(\xi)\) with \(\mathcal P(0)_{ij}=\pi_j\). We have
\[
 \lambda(\xi)=-\xi^T\mathsf D\xi+O(|\xi|^3).
 \tag{3}
\]
For clarity, verify identification with actual diffusion. For direction \(h\in\mathbb R^2\), write \(c_{ij}(a)=h\cdot a\). Uniform type-stationary mean of \(b_i=\sum_{j,a}q_{ij}(a)c_{ij}(a)\) is zero by pairing reverses, \(\sum_i\pi_i b_i=0\). Solve \(Q(0)f=-b\) on zero-mean real type vectors. Then \(h\cdot(Z_t-Z_0)+f(I_t)-f(I_0)\) is a martingale with bounded single-jump size. For arbitrary initial type, expected bracket per \(t\) tends by finite type ergodicity to
\[
 \sum_{i,j,a}\pi_i q_{ij}(a)(c_{ij}(a)+f(j)-f(i))^2 .
\]
The corrector is bounded, hence it does not change the limiting second moment divided by \(2t\). By polarization the diffusion tensor exists, and
\[
 h^T\mathsf D h
  =\frac12\sum_{i,j,a}\pi_i q_{ij}(a)(h\cdot a+f(j)-f(i))^2 .
 \tag{4}
\]
If this were zero for nonzero h, cancellation on every positive-rate edge and summation along closed internal walks would force \(h\cdot e_1=h\cdot e_2=0\), contradiction. Therefore \(\mathsf D>0\).

In the spectral perturbation, normalize the analytic eigenvector \(u(th)\) by \(\sum_i\pi_i u_i(th)=1\). Differentiating the eigenrelation at \(t=0\) gives \(\lambda'(0)=i\sum_i\pi_i b_i=0\) and \(Q(0)u'(0)=-ib\). Hence \(u(th)=1+it f+O(t^2)\). Insert into (2) and divide by its norm squared to find \(-\lambda(th)=t^2 h^T\mathsf D h+O(t^3)\). Analytic Taylor in two variables and arbitrary h yield (3). (Use a different variable for spectral t than physical time; this derivative is at Fourier origin.)

For \(\xi\not\equiv0\pmod{2\pi\mathbb Z^2}\), there cannot be a zero eigenvalue: equality in (2) gives \(f(i)=e^{i\xi\cdot a}f(j)\) on all positive-rate edges. Connected type graph forces all moduli equal and nonzero for a nonzero eigenvector. Following closed internal walks then gives \(e^{i\xi\cdot e_\ell}=1\) for \(\ell=1,2\), contradiction. By compactness of the Fourier torus, all eigenvalues are bounded away from zero negatively outside any fixed neighborhood of origin. Near zero all other eigenvalues are likewise uniformly negative. Choose the neighborhood small enough that \(\lambda(\xi)\le-c|\xi|^2\) by (3).

Fourier inversion of the translation-invariant semigroup gives
\[
 p_t((z,i),(z',j))=(2\pi)^{-2}\int_{[-\pi,\pi]^2}
       e^{-i\xi\cdot(z'-z)} (e^{tQ(\xi)})_{ij}\,d\xi.
\]
The non-top or away-from-zero contributions are exponentially small by the preceding spectral bounds. For top near zero change variable \(\eta=\sqrt t\,\xi\): DCT using \(e^{-c|\eta|^2}\), \(\mathcal P(0)_{ij}=\pi_j\), (3), for each fixed offset \(z'-z\), gives
\[
 p_t((z,i),(z',j))\sim\frac{\pi_j}{4\pi t\sqrt{\det\mathsf D}},
 \qquad t\to\infty. \tag{5}
\]
Indeed \(\int_{\mathbb R^2}e^{-\eta^T\mathsf D\eta}\,d\eta=\pi/\sqrt{\det\mathsf D}\). Uniformity over any finite collection of displacements and types is immediate. This argument uses actual lifted irreducibility, not just connectivity of types; omitting the translation subgroup test would be wrong in general.

## 3. Marked-site occupation identity proves the exact mean

For each site \(x\in\mathbb Z^2\), define its finite target in the lifted chain as
\[
 F_x=\{(x-a,i): a\in A_i,\ i\in\mathcal I\}.
\]
The marked walk has visited x iff it hits \(F_x\). Let \(\tau_x\) be this first hitting time, with \(\tau_x=0\) permitted. Write \(m=\sum_i\pi_i|A_i|>0\). By (5), for \(b\in F_x\) with translation invariance and the finite displacement set of \(F_x\),
\[
 G_T(b,x)=E_b\int_0^T{\bf1}_{F_x}(Z_s,I_s)\,ds
      \sim \frac{m}{4\pi\sqrt{\det\mathsf D}}\log T=:c\log T,\tag{6}
\]
uniformly over x and b in this target. Heat-kernel asymptotic integrates to logarithm by elementary comparison after a fixed time, contributions at bounded times finite.

On the other hand, the exact occupation identity and finite-type mixing give, from any initial type,
\[
 \sum_x E\int_0^t {\bf1}_{F_x}(Z_s,I_s)\,ds
    = E\int_0^t |A_{I_s}|\,ds=mt+O(1). \tag{7}
\]
The O(1) uniform in initial type follows from exponential convergence of a finite irreducible continuous-time chain to stationary type law. In a fixed-L spider, \(|A_i|=L\) and (7) is exactly Lt. Nonnegative Fubini and strong Markov at each \(\tau_x\) express the left side as \(\sum_xE[{\bf1}_{\tau_x\le t}G_{t-\tau_x}((Z_{\tau_x},I_{\tau_x}),x)]\). Bound \(G_{t-\tau_x}\le G_t\) and use (6):
\[
 mt+O(1)\le (1+o(1))c\log t\,E R_t .
\]
Conversely at time \((1+\delta)t\), for any fixed \(\delta>0\), restrict the sum in (7) to sites with \(\tau_x\le t\), so remaining time at least \(\delta t\); this gives
\[
 m(1+\delta)t+O(1)\ge (1-o(1))c\log(\delta t)\,E R_t.
\]
First \(t\to\infty\), then \(\delta\downarrow0\), squeeze \(E R_t\sim (m/c)t/\log t=4\pi\sqrt{\det\mathsf D}\,t/\log t\), uniformly in initial type since finite. Cancellation of the mean occupancies is why a bounded finite collection of moving legs has the same leading range constant as the walker itself; the count is of genuinely occupied physical lattice sites, not configuration states.

## 4. All finite Lp weak laws for the marked range

This is a short strengthening beyond the source's expected coefficient. Let \(H(t)=\sup_i E_iR_t\sim A t/\log t\), where \(A=4\pi\sqrt{\det\mathsf D}\). For every positive integer r,
\[
 \sup_i E_i R_t^r\le r! H(t)^r.\tag{8}
\]
To prove this, expand the power as sum over ordered r-tuples of sites with every first hitting time ≤t. Among the r tuple positions choose an earliest hit (ties counted multiple times for an upper bound). Condition at that first hit, and sum over all remaining tuple sites whose first hits are at or after this time and by t; they must be visited by the future marked path including its starting marked set. Dropping the lower restriction on their previous hits raises the count. By strong Markov their moment conditional bound is at most \(\sup_i E_iR_t^{r-1}\), since the remaining horizon≤t and translation-invariant law. Summing over the first tuple site contributes \(E R_t\); r choices of earliest tuple position. Induction yields (8). Repeated sites, simultaneous marks, and first hits at zero cause no issue because this is an overcount, not an exact ordering identity.

Divide [0,t] into \(k=\lfloor\sqrt{\log t}\rfloor\) equal intervals of length \(b=t/k\), including endpoints. Let \(Y_j\) count distinct marked sites in interval j alone. Then \(R_t\le\sum_jY_j=:U_t\). Conditional on each block starting state, Markov property and (1)'s already-proved expectation imply
\[
 E[Y_j\mid\mathcal F_{(j-1)b}]=(1+o(1))A b/\log b
\]
uniformly in starting state, and conditional second moment \(\le2H(b)^2\) by (8). Centered block counts minus their conditional means form martingale differences for the block filtration, with total variance ≤\(2k H(b)^2\). Since \(k\to\infty\), \(b\to\infty\), \(\log b/\log t\to1\), the normalized \(U_t\log t/t\to A\) in L². Moreover
\[
 E[(U_t-R_t)\log t/t]=E[U_t\log t/t]-E[R_t\log t/t]\to0.
\]
This nonnegative gap therefore tends to zero in L¹, yielding \(R_t\log t/t\to A\) in L¹ and probability. Equation (8) bounds every higher integer moment uniformly after normalization, so uniform integrability yields Lp convergence for every finite \(p\ge1\). This does not assert an almost sure law or the finer fluctuations; those are known for many anchor-range models but not claimed for arbitrary marked ranges here.

## 5. Verify actual source's cube spider for all spans/leg counts

Take integer \(S\ge1\) (for real cube span replace by floor), \(1\le L\le(S+1)^2\). Use unlabelled occupied set \(C_t\) and anchor \(Z_t\) the lexicographically smallest occupied site, a translation-equivariant integer choice; normalized \(I_t=C_t-Z_t\), \(A_i=i\) are finite shapes/offsets with exactly L points. Individual legal physical nearest-neighbor moves occur at unit rate and reversibility is exact, so this is a process of Section 1 with uniform \(\pi\) on its shape states whenever connected. The center is \(Z_t+L^{-1}\sum_{a\in A_{I_t}}a\); this correction is bounded.

First, the whole unlabelled shape graph is connected. Every admissible shape, after some translation, has a representative L-subset of finite box \(\{0,\dots,S\}^2\). Any two L-subsets of a connected finite graph are connected under exclusion moves to empty neighboring sites. To see it, on the box graph take an ordinary transposition generating family of adjacent vertex swaps (obtain any permutation by routing transpositions along paths); a permutation sends the occupancy of the first subset to the second, and each adjacent swap either changes occupancy via a legal exclusion move or swaps two equal occupancies and can be omitted. Every intermediate subset stays in this box and hence satisfies the span constraint. Project this path to shapes. This proves internal connectedness, including possible frozen full occupancy as its trivial one-state graph. We intentionally use unlabelled shapes, as physical sites and centers are label invariant and this avoids unnecessary label-permutation connectivity questions.

Next, if \(L\le S(S+1)\), select any L-subset of the \(S\)-column rectangle \(\{0,\ldots,S-1\}\times\{0,\ldots,S\}\). The whole set can be translated by \(+e_1\), moving its legs sequentially in order of decreasing horizontal coordinate (ties arbitrary). No move encounters a still occupied site ahead, because that potential occupant has either already moved or was initially absent. No moved leg collides with a stationary or another moved leg (translation is one-to-one and decreasing order only matters along rows). All intermediate positions remain within \(\{0,\ldots,S\}^2\), so the span is legal. Thus we have a positive-rate closed internal shape walk of displacement \(e_1\). Similarly use an L-subset of the \(S\)-row rectangle \(\{0,\ldots,S\}\times\{0,\ldots,S-1\}\) to construct a closed walk of displacement \(e_2\). The two walks can be based at one common shape by internal connectedness: follow a connecting path, execute the translation at its endpoint shape, follow the translated reverse connecting path. Net displacement is the desired unit vector. Reversibility gives negative units too. Hence the actual lifted chain is irreducible and Section4's full translation condition holds. The tensor \(\mathsf D=D I_2\) by square rotations/reflections of physical jump rules and independence of the asymptotic tensor from initial shape. Although the lex anchor itself does not commute with every symmetry, the physical center does, and differs only by bounded correction; thus symmetry applies to its limiting tensor. Therefore (1) gives \(A=4\pi D>0\) for all mobile-source cube cases and all initial configurations, not just large S or stationary mixture.

For \(L>S(S+1)\), every legal configuration occupies both extreme columns and both extreme rows of its axis-aligned bounding box of side S: otherwise at most \(S(S+1)\) sites available. Fix its initial containing box of side S, necessarily unique. Before a first proposed exit from this box, the configuration still has L sites in the box and therefore occupies every extreme row/column somewhere. A hop outside any side would leave an occupant on the opposite side (a distinct leg) and violate span S. Hence no exit is possible. The range and center increment are bounded, so \(A=D=0\), trivially satisfying equality. This also treats full box, and source condition (3) p3 for mobility. At S=0 only L=1 permitted and the single leg has no pair constraint, so is an ordinary random walk, A=4π and D=1; the stated immobility count is only for S≥1 and L≥2. More generally L=1 consists of ordinary random walk, prior, and satisfies equality regardless of span.

## 6. Euclidean bipedal case

For two legs and Euclidean span \(\ell\ge\sqrt2\), the relative difference (labelled for this argument) lies in \(D_\ell=(\mathbb Z^2\cap \ell B_2^2)\setminus\{0\}\). Its nearest-neighbor graph is connected: reducing nonzero coordinate magnitudes toward unit axes never increases norm and never needs to pass through zero until a unit axis is reached; the four unit-axis points connect via the four allowed diagonal points of norm √2. Every such nearest-neighbor difference change is a move of one of the legs. Thus labelled or unlabelled relative graph connected. A vertical adjacent pair can translate by \(+e_1\) sequentially within distances ≤√2, likewise a horizontal adjacent pair by \(+e_2\). The actual full translation criterion follows exactly as in cube. Symmetry gives isotropic D and (1). For \(1\le\ell<\sqrt2\) only unit-axis differences are legal; any unit single-leg move either collides or produces difference of norm≥√2, so frozen. For \(\ell<1\) no two-leg configuration exists. This proves all Euclidean bipedal cases. For Euclidean L>2, theorem applies whenever the finite internal shape graph is connected and full translation subgroup verified; we do not assert that for every possible tightly packed Euclidean span.

## 7. Interpretation and scope

Source Table I/II small discrepancies between simulation estimates of A and 4πD cannot persist in the actual asymptotic memory-free von Neumann model: the quantities are exactly proportional in the limit. Large-time logarithmic corrections make finite numerical differences plausible. The theorem is only leading-order range; no fitted second-order constant or uniform relation as S changes with t follows. Source's multi-leg absence of exact hop-count identity is explicitly acknowledged in Section II.B p4 Eq(11) (tripod right hop rate 2, left 1 at a max-span corner); our separate large-span proof respects this. Present theorem only Markovian memory-free motion; fresh-substrate speed asymmetry of Section V changes the Markov state space infinitely and is not addressed.

Priori anchor-range results such as Nándori are closely related; the new claimed candidate is the physical marked-range and precise source verification, not a first random-walk range theorem. No external priority or peer review assertion.
