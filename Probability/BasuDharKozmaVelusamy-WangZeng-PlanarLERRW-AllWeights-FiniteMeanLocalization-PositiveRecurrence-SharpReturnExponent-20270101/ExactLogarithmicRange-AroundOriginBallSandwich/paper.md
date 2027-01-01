# Logarithmic growth of the entire planar edge-reinforced random walk range at every initial weight

Blake Stone — January 1, 2027

## Abstract

The preceding all-weight planar localization theorem gives a reversible positive recurrent mixing representation and spatial exponential tails for the linearly edge-reinforced random walk on the square lattice at every finite initial weight. Here we prove that its visited set grows on exactly the logarithmic spatial scale, almost surely, in the stronger sense of an inner and outer lattice-ball sandwich. In particular the number of visited vertices has order \((\log n)^2\) almost surely, and the first hitting times of distant sites are exponentially large in their distance, uniformly outside a random finite ball. The lower bound requires more than positive recurrence: we retain the joint random potential in the finite-volume localization limit and use its one-dependence and the Gamma negative moments to verify simultaneous exponentially bounded costs of all canonical lattice paths. Quenched independent excursions then hit an entire logarithmic ball by time \(n\). The same ball sandwich applies to the discrete jump sequence of a random-weight vertex-reinforced jump process with iid positive finite-mean couplings having some finite negative moment. We give no limiting deterministic shape or exact radius coefficient.

## 1. Statement, dependence and priority

On \(\mathbb Z^2\) with nearest-neighbor edges, let \(X_0=o\) and let \(X\) be the linearly edge-reinforced random walk (LERRW) with fixed initial edge weights \(a>0\), increasing an edge weight by one on every crossing. Write \(|x|=|x-o|_1\), \(B(r)=\{x:|x|\le r\}\), \(\mathcal R_n=\{X_0,\ldots,X_n\}\), \(M_n=\max_{k\le n}|X_k|\), and \(\tau_x=\inf\{k\ge0:X_k=x\}\). All logarithms are natural.

**Theorem.** At every fixed \(a>0\), there exist deterministic constants \(0<c_a<C_a<\infty\) such that almost surely, for all sufficiently large integers \(n\),
\[
 B(c_a\log n)\ \subseteq\ \mathcal R_n\ \subseteq\ B(C_a\log n).
 \tag{1}
\]
Equivalently, for some deterministic \(0<d_a<D_a<\infty\), almost surely for all sites \(x\) outside a random finite ball,
\[
 \exp(d_a|x|)\le \tau_x\le \exp(D_a|x|).
 \tag{2}
\]
In particular, almost surely \(M_n\asymp_a\log n\) and \(|\mathcal R_n|\asymp_a(\log n)^2\), with deterministic comparison constants. For each fixed \(p>0\) we also have
\[
 {\mathbb E}M_n^p\asymp_{a,p}(\log n)^p,\qquad
 {\mathbb E}|\mathcal R_n|^p\asymp_{a,p}(\log n)^{2p},
 \qquad n\to\infty.
 \tag{3}
\]

The same almost-sure conclusions (1)–(2), with constants depending only on the weight law, hold for the discrete jump sequence of a vertex-reinforced jump process (VRJP) with independent identically distributed strictly positive couplings \(W_e\) satisfying
\[
 {\mathbb E}W_e<\infty,\qquad {\mathbb E}W_e^{-\eta}<\infty
 \quad\text{for some }\eta>0.
 \tag{4}
\]
The latter statement is conditional on the original coupling realization for almost every such realization, and concerns the jump count rather than physical continuous time. We do not assert the annealed moment statement (3) under this general weight hypothesis.

The exact principal input is [1, Theorems 1–3, Corollary 1A and Eq. (34)], the companion proof of the all-weight exponential localization of the planar mixing field and the matching \(-1/2\) first-return power exponent. Its Gamma mixture uses \(W_e\sim\Gamma(a,1)\), which satisfies (4). We use the main theorem, not a new proof of its localization estimate.

Merkl–Rolles [2, Theorem 2.1 and Corollary 2.2] prove an exponential spatial tail and deduce the logarithmic maximal-distance **upper** bound by a time union bound and Borel–Cantelli on their multilevel ladders at large initial weights. Angel–Crawford–Kozma [3, Theorem 2] establish small-initial-weight localization on bounded-degree graphs. These are direct antecedents of the upper estimate, not claimed anew as general methods. For the square lattice, the all-weight localization input is [1], itself answering the question in Basu–Dhar–Kozma–Velusamy [4, Remark 2] using Wang–Zeng [5]. The companion below gives the two-sided all-weight range, including all target sites in the inner logarithmic ball, by a different lower-bound argument. No exact growth coefficient or shape theorem is claimed.

## 2. A joint potential and mixing-field limit

For completeness, retain the auxiliary potential when passing to the infinite-volume mixing construction of [1, §7], rather than retaining only its edge weights and pinned field. On each sufficiently large odd square torus, let \(W_e\) be iid with law (4), let the random potential \(\beta\) have its finite-graph law conditional on \(W\), and let
\[
 U_i=\frac{G(o,i)}{G(o,o)},\qquad G=(2\operatorname{diag}\beta-W)^{-1}.
\]
The positive reversible conductances and transition probabilities are
\[
 c_{ij}=W_{ij}U_iU_j,\quad \pi(i)=\sum_{j\sim i}c_{ij},
 \quad p(i,j)=c_{ij}/\pi(i).
 \tag{5}
\]
The finite-volume VRJP representation, and its Gamma specialization to LERRW, are unchanged from [1].

The joint array \((W,U,\beta)\) is tight on the countable product of the positive-coordinate spaces. Indeed [1, §7] proves tightness for \((W,U)\), including away from zero: for any fixed path from \(o\), its positive fields are bounded below by products of the ratios \(W_{ij}/(2\beta_j)\); common positive edge laws and bounded first potential moments give an arbitrarily high-probability positive lower bound on the finite path. The additional potential coordinates are also tight above, since their common first moment is
\[
 {\mathbb E}(2\beta_i)=1+4{\mathbb E}W_e.
 \tag{6}
\]
Here we use the one-coordinate derivative of the exact finite potential Laplace law [1, Eq. (5)] at zero. For the lower tail the same Laplace law gives, at any \(\lambda>0\),
\({\mathbb E}e^{-\lambda\beta_i}\le(1+\lambda)^{-1/2}\).
In particular
\[
 \Pr(\beta_i\le u)\le e\,{\mathbb E}e^{-\beta_i/u}\le e\sqrt u,\qquad u>0.
\]
These bounds are uniform in torus size, so the product tightness argument applies simultaneously to all coordinates: choose compact intervals with summable chosen marginal error probabilities. Periodize the finite arrays to the lattice, then take a subsequential weak limit.

Every fixed finite edge set has its prescribed iid coupling law in the limit. The joint potential law also preserves the relevant independence. In the finite torus conditional on all \(W\), \(\beta\) has Laplace transform on a vertex subset \(D\)
\[
 \prod_{i\in D}(1+\lambda_i)^{-1/2}
 \exp\left\{
 -\sum_{\{i,j\}\subset D}W_{ij}
      (\sqrt{(1+\lambda_i)(1+\lambda_j)}-1)
 -\sum_{i\in D}\eta_D(i)(\sqrt{1+\lambda_i}-1)
 \right\},
 \tag{7}
\]
where \(\eta_D(i)=\sum_{j\notin D}W_{ij}\). If \(D\) consists of pairwise nonadjacent vertices, no internal edge terms occur. Conditional on \(W\), these potential coordinates are independent, and each one's conditional marginal depends only on the couplings incident to that individual vertex. The incident edge sets of distinct nonadjacent vertices are disjoint. Since the \(W\)'s are independent, averaging (7) over \(W\) shows that the \(\beta_i\) at all such vertices are jointly independent even unconditionally. For any fixed finite nonadjacent subset in the lattice, sufficiently large tori preserve nonadjacency, so finite-dimensional weak convergence preserves this independence (equivalently use the factored Laplace transforms). Thus in the limit the entire even-vertex family of potentials is jointly independent, as is the odd-vertex family. The two families need not be independent of each other or of the edge weights. The uniform bound (6) passes by nonnegative truncation to the limit; equality is not needed.

Projecting this joint limit onto \((W,U)\) gives a legitimate mixing law with the exact positive recurrence, conditional path representation, and spatial estimates from [1, §7]. Indeed the tightness and convergence arguments there apply to each subsequence and do not require uniqueness of the limiting fields. In particular \(\sum_x\pi(x)<\infty\) almost surely. For general (4), [1, Eq. (25a)] supplies deterministic constants \(h,c,C>0\) such that
\[
 {\mathbb E} \pi(x)^h\le C e^{-c|x|}.
 \tag{8}
\]
For the Gamma specialization [1, Eq. (4)] also supplies the stronger annealed bound
\[
 \sup_{k\ge0}\Pr(X_k=x)\le C_a'e^{-c_a'|x|}.
 \tag{9}
\]

The full finite-volume field equation, including its nonnegative source term at the pin, states
\[
 2\beta_iU_i-\sum_{j\sim i}W_{ij}U_j
     =1_{\{i=o\}}/G(o,o)\ge0.
\]
The inequality depends continuously on finitely many positive coordinates and is closed as a weak inequality; by the finite-array limit it holds for all lattice vertices almost surely. Consequently for every ordered nearest-neighbor edge, using first the inequality at \(i\) and then at \(j\), we obtain
\[
 p(i,j)=\frac{W_{ij}U_j}{\sum_{z\sim i}W_{iz}U_z}
 \ \ge\ \frac{W_{ij}U_j}{2\beta_i U_i}
 \ \ge\ \frac{W_{ij}^2}{4\beta_i\beta_j}.
 \tag{10}
\]
This works also for edges incident to the pin, which is necessary to bound the probability of an entire excursion path. Countably many inequalities suffice, so they hold simultaneously on one event of probability one.

## 3. Uniform exponential lower bound on canonical paths

For every \(x\ne o\), fix the monotone shortest lattice path \(\gamma_x=(x_0=o,x_1,\ldots,x_r=x)\) which first adjusts the first coordinate and then the second coordinate, where \(r=|x|\). Each step increases distance from \(o\) by one; no vertex or edge repeats, and \(x_i\) has the parity of \(i\) relative to \(o\). Define the probability of following the exact path in the mixing environment by
\[
 q_x=\prod_{i=1}^{r}p(x_{i-1},x_i).
\]
We prove that a deterministic constant \(A<\infty\), depending only on the law of \(W_e\), satisfies
\[
 q_x\ge C(\omega)e^{-A|x|}\qquad(x\ne o)
 \tag{11}
\]
for a strictly positive random constant \(C(\omega)\).

To show this, put \(L_e=\max(0,-\log W_e)\) and \(B_i=\max(0,\log\beta_i)\). Equation (10) gives the simultaneous deterministic inequality
\[
 -\log q_x\le r\log4+2\sum_{e\in\gamma_x}L_e
                     +2\sum_{i=0}^r B_{x_i}.
 \tag{12}
\]
The coefficient two on the potential sum is a harmless upper bound on the multiplicity of each vertex over adjacent edges. By (4), \({\mathbb E}e^{t L_e}\le1+{\mathbb E}W_e^{-t}<\infty\) for \(0<t\le\eta\). By (6), \({\mathbb E}e^{t B_i}\le1+{\mathbb E}\beta_i^t\le 2+{\mathbb E}\beta_i<\infty\) for \(0<t\le1\), uniformly over vertices. Choose \(u>0\) such that \(6u\le\min(\eta,1)\), and let \(H\ge1\) uniformly bound these two expectations at exponent \(6u\).

The three sums, over edges, even vertices, and odd vertices respectively, need not be jointly independent. Apply Hölder with three exponents equal to three to the exponential of their sum, and apply independence **within** each sum. The edges of a monotone path are distinct, and all vertices of each parity class are nonadjacent, so the required independence was proved in §2. From (12),
\[
 {\mathbb E} e^{u(-\log q_x)}
 \le 4^{ur} H^{r/3}H^{N_{\rm even}/3}H^{N_{\rm odd}/3}
 =4^{ur} H^{(2r+1)/3},
 \tag{13}
\]
where \(N_{\rm even}+N_{\rm odd}=r+1\). In particular for some deterministic \(A\) large enough,
\[
 \Pr(-\log q_x>A r)\le H^{1/3}e^{-2r}\qquad(r\ge1).
 \tag{14}
\]
For instance choose \(u A\ge u\log4+(2/3)\log H+2\). There are exactly \(4r\) sites of distance \(r\) in the square lattice. The sum of the right side of (14) over all nonzero sites is finite. Borel–Cantelli therefore implies that almost surely \(q_x\ge e^{-A|x|}\) for every sufficiently distant site. All exceptional nearby sites form a finite set and have positive \(q_x\); taking the smaller of one and all their \(q_x e^{A|x|}\) gives \(C(\omega)>0\) and proves (11). This is a uniform statement over sites, not merely a bound on a single ray.

## 4. Excursion coverage of an entire logarithmic ball

Fix any mixing environment satisfying positive recurrence and (11). The successive excursions between visits to \(o\) are independent and identically distributed by the Markov strong Markov property. Their lengths have finite mean
\[
 m_\omega={\mathbb E}_o^\omega T_o^+
          =\frac{\sum_x\pi(x)}{\pi(o)}\in[1,\infty)
\]
by Kac's formula. Let \(S_j\) be the time of the \(j\)-th completed excursion. The strong law for these lengths gives \(S_j/j\to m_\omega\) almost surely under the fixed environment. Therefore, with \(N_n=\lfloor n/(2m_\omega)\rfloor\),
\[
 S_{N_n}\le n
 \tag{15}
\]
for every sufficiently large integer \(n\), almost surely.

Each excursion hits a specified nonzero site \(x\) with probability at least \(q_x\): the event of following \(\gamma_x\) is contained in hitting \(x\) before the next return to \(o\), since this monotone shortest path does not revisit \(o\). Thus the probability that none of the first \(N_n\) complete excursions visits \(x\) is at most
\[
 (1-q_x)^{N_n}\le\exp(-N_n C(\omega)e^{-A|x|}).
\]
Choose deterministic \(c_*=1/(2A)>0\). For all \(x\in B(c_*\log n)\), the last exponential is at most \(\exp(-C_\omega' n^{1/2})\) for all large \(n\), with \(C_\omega'>0\). Here \(N_n\ge n/(4m_\omega)\) for sufficiently large \(n\). The ball contains at most \(C(1+\log n)^2\) sites, so the fixed-environment probability that any site in it is missed by all first \(N_n\) excursions is bounded by
\[
 C(1+\log n)^2\exp(-C_\omega' n^{1/2}).
\]
This is summable over \(n\) for every fixed admissible environment. Borel–Cantelli shows that almost surely every sufficiently large \(n\) has the entire ball visited by the end of excursion \(N_n\). Intersecting this event with (15) proves
\[
 B(c_*\log n)\subseteq \mathcal R_n
\]
eventually, with quenched probability one in almost every environment. No independence between coverage events for different sites or times is needed.

## 5. Upper bound, uniform hitting times and moments

For the general weight law (4), the annealed numerator estimate (8) gives, for a fixed deterministic \(0<d<c/h\),
\[
 {\mathbb E}\sum_x e^{h d |x|}\pi(x)^h<\infty.
\]
It follows that almost surely \(\pi(x)\le A_\omega e^{-d|x|}\) at every site, with a finite random \(A_\omega\), and \(0<\pi(o)<\infty\). Quenched detailed balance gives \(p^k(o,x)\le\pi(x)/\pi(o)\); consequently
\[
 \Pr_o^\omega(|X_k|>r)\le C_\omega(1+r)e^{-d r}
\]
uniformly in \(k\). For a deterministic \(C_*>3/d\), union bound over \(0\le k\le n\) shows that the quenched probability of \(M_n>C_*\log n\) is at most \(C_\omega (1+\log n)n^{1-dC_*}\), a summable sequence. Applying Borel–Cantelli conditionally proves the outer ball of (1). This proves (1) in the joint mixing law, hence in the annealed walk law. For general VRJP, the joint conditional representation of [1, Corollary 1A and §7] also yields it conditional on almost every original coupling configuration: a joint event of probability one has conditional probability one almost surely.

The equivalence between the ball sandwich and the stated uniform hitting-time bounds uses only monotonicity of the visited set. The inner bound, applied to \(n=\lceil e^{|x|/c_*}\rceil\), proves \(\tau_x\le e^{D|x|}\) for any fixed \(D>1/c_*\) and all sufficiently large \(|x|\). For such distant sites their hitting times are large (even deterministically \(\tau_x\ge |x|\)); the outer bound at time \(\tau_x\) gives \(|x|\le C_*\log\tau_x\), hence \(\tau_x\ge e^{|x|/C_*}\). Conversely uniform eventual hitting-time bounds imply a ball sandwich with adjusted constants, since the finite exceptional sites are eventually all visited. The square-lattice ball has size \(1+2\lfloor r\rfloor(\lfloor r\rfloor+1)\), giving the radius and cardinality orders in the theorem.

For the Gamma LERRW case use the stronger **annealed** estimate (9). Summing over the sites outside radius \(r\) and absorbing the prefactor \(1+r\) in a slightly smaller deterministic exponent gives
\[
 \Pr(M_n>r)\le \min\{1,C(n+1)e^{-d' r}\}\qquad (r\ge0).
 \tag{16}
\]
Choose \(r_0=K\log(n+2)\) with \(K>2/d'\), and integrate the tail formula
\({\mathbb E}M_n^p=\int_0^\infty p\,r^{p-1}\Pr(M_n>r)\,dr\).
The part up to \(r_0\) is at most \(r_0^p\). For the rest, substituting \(r=r_0+s\) and using (16) shows it is at most \(C_p(n+1)e^{-d'r_0}(1+r_0^p)\); for \(0<p<1\) the bound is also immediate from \(r^{p-1}\le1\) for \(r\ge r_0\ge1\). This establishes the upper estimate \({\mathbb E}M_n^p=O((\log n)^p)\). Since \(|\mathcal R_n|\le C(1+M_n)^2\), it establishes the corresponding upper estimate for \(|\mathcal R_n|^p\). The almost-sure inner ball eventually gives its deterministic lower comparison constants with probability tending to one as \(n\to\infty\), proving both matching moment lower bounds. No annealed integrability of the quenched mean excursion length was used; in the Gamma case the annealed mean first-return time is in fact infinite by [1].

## 6. References and exact scope

[1] B. Stone, *Planar edge-reinforced walk at every finite initial weight: exponential localization and positive recurrent mixing chains*, January 1, 2027. Exact reviewed manuscript SHA-256 a99c13bb24ce0405f0788c5c3ad6c97d108fd81b69d767d55f41b9b3184ecc0d, Theorems 1–3, Corollary 1A and Eqs. (25a), (34). The all-weight localization and matching first-return exponent are credited fully to this companion.

[2] F. Merkl and S. W. W. Rolles, *Asymptotic behavior of edge-reinforced random walks*, Ann. Probab. 35 (2007), 115–140, DOI 10.1214/009117906000000674, https://arxiv.org/pdf/math/0511750 , exact Theorem 2.1 and Corollary 2.2, and proof p. 25: logarithmic maximum-distance upper method on multilevel ladders.

[3] O. Angel, N. Crawford and G. Kozma, *Localization for linearly edge reinforced random walks*, Duke Math. J. 163 (2014), 889–921, https://arxiv.org/abs/1203.4010 , Theorem 2, small-weight localization.

[4] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1, December 29, 2026, https://arxiv.org/pdf/2612.47168v1 , Theorem 2 and Remark 2, printed p. 23.

[5] J. Wang and X. Zeng, *Exponential decay of fractional moments in the \(H^{2|2}\) model on \(\mathbb Z^2\)*, arXiv:2610.10982v2, October 22, 2026, https://arxiv.org/pdf/2610.10982v2 . Constant-weight localization and finite potential laws as used in [1].

Targeted current and historical source searches for the LERRW planar all-weight range, logarithmic maximum displacement and lower radius, and VRJP visited logarithmic ball found the exact older upper method [2] and one-dimensional or different reinforcement models but no corresponding all-weight planar two-sided ball sandwich. This theorem is a consequence of the newly established all-weight localization framework; it makes no separate first claim about exponential localization itself.
