# Divergence at the critical half moment of the return time of localized edge-reinforced walks

Blake Stone — January 1, 2027

## Abstract

The preceding all-weight planar localization theorem gives the first-return tail power \(-1/2\) for linearly edge-reinforced random walk on the square lattice at every finite initial weight, up to logarithmic factors. Those estimates alone leave the critical half moment undecided. We prove that the critical moment always diverges, and quantitatively that the truncated half moment grows at least as a constant times \(\log\log n\). The proof uses the location of the resistance growth along a fixed lattice ray, not a lower-tail independence assumption: exponential spatial localization forces large average logarithmic resistance increments, and a uniform negative transition-moment bound prevents all this growth from concentrating on very small transition probabilities. The exact root-change identity then cancels the half-moment scale after summing survival probabilities over disjoint logarithmic-scale bands. The same argument applies in all higher-dimensional lattice regimes with the known small-initial-weight localization estimate. In these regimes it also extends the previously obtained first-crossing lower-bound method to give matching return-tail power \(-1/2\) and the complete positive-moment criterion. No exact \(\sqrt n\)-scaled tail constant is asserted.

## 1. Precise statements and scope

Let \(T=T_o^+\) be the first positive return time to the origin for linearly edge-reinforced nearest-neighbor random walk (LERRW) on \(\mathbb Z^d\), started at the origin, with initial edge weight \(a>0\), increasing the traversed edge weight by one each time. Write \(S(n)=\Pr_o(T\ge n)\).

We consider \(d=2\) and every finite \(a>0\), and also \(d\ge3\) with all sufficiently small \(a>0\) for which the uniform finite-graph localization estimate of Angel–Crawford–Kozma [4, Theorem 2] applies. More generally the proof works for any \(d\ge2,a>0\) satisfying the uniform stationary-ratio estimate (4) below. The \(d=1\) exact-order tail is already known by Basu–Dhar–Kozma–Velusamy [2, Theorem 1], so its critical moment divergence is immediate there and is not claimed as new.

**Theorem.** In the stated localized lattice regimes there are constants \(b,c,C>0\), depending only on \(d,a\), such that
\[
 \frac{c}{\sqrt n(1+\log n)^b}\ \le\ S(n)\
 \le\ \frac{C(1+\log n)^d}{\sqrt n}\qquad(n\text{ sufficiently large}).
 \tag{1}
\]
In particular \(\lim_{n\to\infty}\log S(n)/\log n=-1/2\). At the critical moment, there is further a constant \(c_0>0\) such that
\[
 \boxed{\qquad {\mathbb E}_o\sqrt{T\wedge n}
 \ \ge\ c_0\log\log n\qquad(n\text{ sufficiently large}),\qquad}
 \tag{2}
\]
and hence \({\mathbb E}_o T^{1/2}=\infty\). Thus
\[
 {\mathbb E}_o T^p<\infty\quad\Longleftrightarrow\quad
                  0<p<1/2\qquad(p>0).
 \tag{3}
\]
Almost-sure recurrence or quenched positive recurrence in these regimes is not a new claim.

The matching planar tail power in (1) is already the conclusion of [1, Theorem 3], the author's preceding all-weight localization theorem. That theorem's logarithmic first-crossing lower bound proves the same power but does not prove divergence at \(p=1/2\), as its logarithmic loss is too large. The upper-bound volume-splitting method was previously recorded in [5] for sufficiently small initial weights. The present new result is (2) in the localized lattice regimes, including all \(a\) on \(\mathbb Z^2\), and the higher-dimensional small-initial-weight application of the matching first-crossing lower bound. The endpoint proof below does not require the separately proved logarithmic range theorem.

## 2. Finite tori and uniform inputs

Use square tori in dimension \(d=2\), and in general the odd torus \(V_N=(\mathbb Z/(2N+1)\mathbb Z)^d\), \(N\ge2\), with simple nearest-neighbor edges. Every vertex has degree \(2d\). Finite-volume LERRW has a mixing law \(Q_o\) on positive reversible conductance ratios, with \(\pi(x)\) the corresponding positive stationary weights, \(p(x,y)\) the transition probabilities, and \(c_{xy}=\pi(x)p(x,y)=\pi(y)p(y,x)\) the edge conductance. The common normalization is immaterial; below take \(\pi(o)=1\). We use exactly the following inputs.

**Uniform localization.** For some \(s\in(0,1/2)\) and constants \(C_1,c_1>0\) independent of \(N\),
\[
 {\mathbb E}_{Q_o}\left[(\pi(x)/\pi(o))^s\right]
       \le C_1e^{-c_1\operatorname{dist}(o,x)}.
 \tag{4}
\]
This is [1, Theorem 2] for \(d=2,a>0\). For every fixed \(d\ge3\) and sufficiently small \(a\), it is a direct consequence of [4, Theorem 2], as already used in [2, Eq. (29), Lemma 16 and proof of Lemma 17]. To see the moment form explicitly, [4] bounds the fractional moment of the mixing edge weight \(c_e/c_{e_1}\), where \(e_1\) is the first crossed edge, by a constant times an exponentially decreasing function of the distance of \(e\) from \(o\), uniformly for maximum degree \(2d\). Take \(s\in(0,1/4)\) and \(a<a_0(s,2d)\) small enough that the exponential base is below one. Since \(\pi(o)\ge c_{e_1}\) and \(\pi(x)=\sum_{e\ni x}c_e\), the fractional power of their ratio is bounded by the sum of the corresponding at most \(2d\) edge-ratio fractional powers. Averaging the joint law of the mixing environment and first edge proves (4).

**Root change.** For every \(v\in V_N\), the mixing law \(Q_v\) rooted at \(v\) instead of \(o\) satisfies
\[
 \frac{dQ_v}{dQ_o}=\sqrt{\frac{\pi(v)}{\pi(o)}}.
 \tag{5}
\]
This is the exact Merkl–Rolles magic-formula root change reproduced in [2, Eq. (30), proof of Lemma 18, printed pp. 21–22]. The other Gamma-factor ratio equals one because all vertices have the same sum \(2da\) of initial incident weights. In particular \({\mathbb E}_{Q_o}\sqrt{\pi(v)/\pi(o)}=1\). The identity concerns the conductance-ratio mixing laws themselves, so it may be applied to any measurable conductance-ratio event. It does not require the auxiliary coupling fields at different roots to use the same normalization.

**Uniform inverse transition moments.** There are \(h>0\), \(C_2<\infty\), depending only on \(d,a\), such that every ordered adjacent pair on every torus obeys
\[
 {\mathbb E}_{Q_o}p(i,j)^{-h}\le C_2 .
 \tag{6}
\]
This is the local calculation in [1, Eq. (35)], valid in every fixed degree. For clarity, in the finite-graph Sabot–Tarrès representation [3] the iid couplings \(W_{ij}\sim\Gamma(a,1)\), the pinned field \(U_i=G(o,i)/G(o,o)>0\), \(G=(2\operatorname{diag}\beta-W)^{-1}\), and the conductances \(W_{ij}U_iU_j\) give the mixing chain. The full field equation, including its nonnegative pin source, yields
\[
 2\beta_i U_i\ge\sum_{z\sim i}W_{iz}U_z,\qquad
 p(i,j)\ge W_{ij}^2/(4\beta_i\beta_j).
\]
The second inequality follows by applying the first at \(i\), then at \(j\). By the finite potential Laplace transform \({\mathbb E}(2\beta_i)=1+2da\). For \(3h\le1\), \(6h<a\), Hölder and the finite Gamma negative moment give
\[
 {\mathbb E}[p(i,j)^{-h}]
 \le4^h({\mathbb E}W_{ij}^{-6h})^{1/3}
       ({\mathbb E}\beta_i^{3h})^{1/3}
       ({\mathbb E}\beta_j^{3h})^{1/3}<\infty,
\]
uniformly at all edges including those touching the pin. No independence between those three factors is needed. In particular \(Y=-\log p(i,j)\ge0\) satisfies \({\mathbb E}e^{hY}\le C_2\), and has uniform first and second moment bounds.

The lattice walk and the torus walk have exactly the same finite path probabilities through any fixed number \(n\) of steps whenever the torus radius \(N\) is larger than \(n\), by matching the reinforced edge history and all possible neighboring choices. The torus estimates below are uniform as long as the ray segment in use does not wrap. Thus we will choose the torus separately for each needed finite time or band of times, avoiding any infinite-volume limit interchange or infinite-volume root-change assertion.

## 3. Resistance growth forces escape probabilities on many ray sites

Fix a deterministic straight ray segment \(v_i=o+(i,0,\ldots,0)\), \(0\le i\le M\), with \(N>M+1\). Put \(R_i=\pi(v_i)/\pi(o)\). In the normalization \(\pi(o)=1\), write
\[
 r_i=\frac1{c_{v_{i-1}v_i}},\qquad A_i=\sum_{j=1}^i r_j,\qquad
 H_i=\Pr_{v_i}^{\pi}(T_o<T_{v_i}^+),\qquad 1\le i\le M.
 \tag{7}
\]
Here \(T_o\) is the first hitting time of \(o\) starting at \(v_i\), and the superscript denotes the quenched reversible chain. The path resistance \(A_i\) gives an upper bound on the effective resistance from \(v_i\) to \(o\) by sending unit current along this path. The exact hitting formula for the reversible chain is the effective conductance of this pair divided by \(\pi(v_i)\): this follows by considering the harmonic voltage with boundary values one at \(v_i\) and zero at \(o\) and calculating outflow from \(v_i\). Consequently
\[
 H_i\ge\frac{1}{R_i A_i}.
 \tag{8}
\]

For \(i\ge2\), set \(D_i=\log(A_i/A_{i-1})>0\). Since \(A_{i-1}\ge r_{i-1}\), and the two consecutive edges have the common endpoint \(v_{i-1}\),
\[
 \begin{aligned}
 D_i&\le \log(1+r_i/r_{i-1})\\
 &=\log\left(1+\frac{p(v_{i-1},v_{i-2})}{p(v_{i-1},v_i)}\right)\\
 &\le\log2-\log p(v_{i-1},v_i).
 \end{aligned}                                                   \tag{9}
\]
Thus by (6), the \(D_i\)'s have uniformly bounded second moments.

Choose a deterministic \(\lambda>0\) so small that \(s\lambda<c_1\). The localization bound (4) implies
\[
 Q_o(R_M>e^{-\lambda M})\le C_1 e^{-(c_1-s\lambda)M}.
\]
We have \(r_M=1/(R_M p(v_M,v_{M-1}))\ge 1/R_M\), so on the complementary event \(\log A_M\ge \lambda M\). Also \(A_M\ge r_1=1/p(o,v_1)\ge1\) for every environment, so \(\log A_M\ge0\). By (6), \({\mathbb E}\log A_1\) is uniformly bounded. All the logarithms are integrable, e.g. by (9) and \(\log A_1=-\log p(o,v_1)\). Therefore for all sufficiently large \(M\), uniformly over all these tori,
\[
 \sum_{i=2}^M {\mathbb E}_{Q_o}D_i
 ={\mathbb E}_{Q_o}\log A_M-{\mathbb E}_{Q_o}\log A_1
 \ge \tfrac12\lambda M.
 \tag{10}
\]

Fix \(b\in(0,1)\), and say the \(i\)-th edge is good if both \(p(v_{i-1},v_i)\ge b\) and \(p(v_i,v_{i-1})\ge b\). By (6) its failure probability is at most \(2C_2 b^h\). Cauchy–Schwarz and the uniform second moment bound from (9) give
\[
 {\mathbb E}_{Q_o}[D_i\,1_{\{\text{not good}\}}]\le C_3 b^{h/2},
 \tag{11}
\]
uniformly in \(i,N\). Take \(b\) sufficiently small that \(C_3 b^{h/2}\le\lambda/4\). Then at least \(\lambda M/4\) of the sum in (10) comes, in expectation, from good edges.

On a good edge, (9) gives \(D_i\le K_b:=\log(1+1/b)\). Also \(r_i/A_i=1-e^{-D_i}\) and \(1/R_i=p(v_i,v_{i-1})r_i\), so by (8),
\[
 H_i\ge p(v_i,v_{i-1})(1-e^{-D_i})
 \ge b \frac{1-e^{-K_b}}{K_b}D_i
 \qquad(\text{good edge}).
 \tag{12}
\]
The last bound follows from concavity of \(1-e^{-t}\) on \([0,K_b]\); its graph lies above the chord through its endpoints. Combining (10)–(12), there exists a deterministic \(\delta\in(0,1)\) such that
\[
 \boxed{\quad
 \sum_{i=1}^{M}{\mathbb E}_{Q_o}H_i\ge\delta M
 \qquad(M\text{ sufficiently large},\ N>M+1).
 \quad}                                                       \tag{13}
\]
This is the central new estimate. Local inverse moment control ensures that a positive density, in expectation, of the total logarithmic growth of the path resistance occurs at sites with appreciable probability of reaching the origin before returning to themselves. It is not necessary to estimate the probability of an entire ray having uniformly bounded transition probabilities, nor to assume any independence of conductances along that ray.

## 4. Selecting a site in each deterministic band of distance scales

The ratio \(R_i\) has both upper and lower exponential scales, in the weak uniform sense needed here. The upper bound above gives
\[
 Q_o(R_i>e^{-\lambda i})\le C_1e^{-(c_1-s\lambda)i}.
\]
For the lower bound detailed balance gives
\(R_i=\prod_{j=1}^i p(v_{j-1},v_j)/p(v_j,v_{j-1})\ge\prod_{j=1}^i p(v_{j-1},v_j)\)
because \(R_0=1\). Therefore, using (6),
\[
 {\mathbb E}(-\log R_i)_+
 \le\sum_{j=1}^i{\mathbb E}[-\log p(v_{j-1},v_j)]\le C_4 i.
\]
No independence is used. Choose \(L>\lambda\) sufficiently large that \(C_4/L\le\delta/8\), and put
\[
 E_i=\{e^{-Li}\le R_i\le e^{-\lambda i}\}.
\]
Markov's inequality for the lower ratio tail and the preceding localization bound imply \(Q_o(E_i^c)\le\delta/4\) for every sufficiently large \(i\), uniformly over the relevant tori.

Choose once and for all an integer \(K>4/\delta\). For a large integer \(m\), apply (13) with \(M=Km\), assuming \(N>Km+1\). Since \(H_i\le1\),
\[
 \sum_{i=m}^{Km}{\mathbb E}_{Q_o}H_i
 \ge \delta Km-(m-1)
 \ge \tfrac34\delta Km .
\]
Removing the failures of \(E_i\) subtracts at most \((\delta/4)Km\). Thus there is a deterministic index \(i=i(m,N)\) with \(m\le i\le Km\) such that
\[
 {\mathbb E}_{Q_o}[H_i1_{E_i}]\ge\delta/2 .
 \tag{14}
\]
The chosen index may depend on the torus, but the lower bound and the distance band are the same for all sufficiently large tori. This deterministic pigeonhole step is crucial: we will use the root-change identity (5) only at this fixed index, not at an index selected as a random function of the environment.

## 5. Root tilt gives a positive half-moment contribution in each band

Let \(S_N(n)=\Pr_o^{V_N}(T_o^+\ge n)\). For any fixed \(i\), on every environment where \(R_i\le1/(2n)\), the quenched chain started at \(o\) avoids \(v_i\) in its next \(n\) steps with probability at least \(1/2\): detailed balance gives \(p^t(o,v_i)\le R_i\) for each positive integer \(t\), so the union bound on visits is at most \(n R_i\le1/2\). By strong Markov at the first visit to \(o\), starting instead at \(v_i\), the event of hitting \(o\) before first return to \(v_i\) and then avoiding \(v_i\) for the next \(n\) steps has probability at least \(H_i/2\). This event ensures first return time at least \(n\), even if the first visit to \(o\) occurs late. Hence
\[
 \Pr_{v_i}^{\pi}(T_{v_i}^+\ge n)\ge
       \tfrac12 H_i1_{\{R_i\le1/(2n)\}}.
\]
Averaging with \(Q_{v_i}\), using the exact root change (5) and translation invariance of the annealed torus LERRW, gives for every \(n\ge1\)
\[
 S_N(n)\ge\tfrac12{\mathbb E}_{Q_o}\!\left[
            \sqrt{R_i}\,H_i1_{\{R_i\le1/(2n)\}}\right].
 \tag{15}
\]

For the given large distance parameter \(m\), put
\[
 \mathcal I_m=\left\{n\in\mathbb N:
             e^{\lambda m}/8\le n\le e^{LKm}\right\}.
\]
Choose a single torus radius \(N\) larger than both \(Km+1\) and the largest time in \(\mathcal I_m\) (it can be arbitrarily larger), then select the deterministic \(i\) by (14). For every environment in \(E_i\), the integer \(q=\lfloor 1/(2R_i)\rfloor\) satisfies
\[
 \tfrac14 e^{\lambda m}\le q\le \tfrac12 e^{LKm},\qquad
 q\ge1/(4R_i),
\]
for all large \(m\), using \(m\le i\le Km\) and absorbing the integer floor once \(1/(2R_i)\ge2\). Therefore all integers \(\lceil q/2\rceil\le n\le q\) belong to \(\mathcal I_m\) and satisfy \(R_i\le1/(2n)\). Their contribution to the weighted sum is
\[
 \sum_{n\in\mathcal I_m}n^{-1/2}1_{\{R_i\le1/(2n)\}}
 \ge \sum_{n=\lceil q/2\rceil}^{q}q^{-1/2}
 \ge \tfrac12\sqrt q\ \ge\ \frac1{4\sqrt{R_i}}.
\]
The exact half-moment tilt cancels this last factor. Summing (15) with weights \(n^{-1/2}\), retaining only \(E_i\), and using (14), we obtain
\[
 \boxed{\quad
 \sum_{n\in\mathcal I_m}n^{-1/2}S_N(n)
 \ge \tfrac18{\mathbb E}_{Q_o}[H_i1_{E_i}]
 \ge \delta/16.
 \quad}                                                       \tag{16}
\]
Because the single torus used for this bound is larger than the whole time band, \(S_N(n)=S(n)\) simultaneously on that band. The inequality in (16) is therefore an unconditional lattice inequality with constants independent of \(m\).

Choose a deterministic integer \(J>LK/\lambda+1\), and integers \(m_j=m_0J^j\) starting from a sufficiently large \(m_0\). Then the bands \(\mathcal I_{m_j}\) are pairwise disjoint: \(LKm_j\) grows strictly slower than \(\lambda m_{j+1}-\log8\), and increasing \(m_0\) handles the initial band. Each fully included band supplies at least \(\delta/16\) to the sum of \(n^{-1/2}S(n)\). The number of these bands whose upper endpoints satisfy \(e^{LKm_j}\le n\) is at least \(c_5\log\log n\) for all sufficiently large \(n\), by solving \(LK m_0 J^j\le\log n\). Hence
\[
 \sum_{k=1}^n k^{-1/2}S(k)\ge c_6\log\log n .
 \tag{17}
\]
For any positive integer-valued \(T\), telescoping and Tonelli give
\[
 {\mathbb E}\sqrt{T\wedge n}
 =\sum_{k=1}^n(\sqrt k-\sqrt{k-1})S(k)
 \ge \tfrac12\sum_{k=1}^n k^{-1/2}S(k),
\]
because \(\sqrt k-\sqrt{k-1}=1/(\sqrt k+\sqrt{k-1})\ge1/(2\sqrt k)\). This proves (2). Monotone convergence gives the divergence of the full critical moment. The argument bounds an accumulated logarithmic average from below; it does not claim a pointwise \(c/\sqrt n\) lower bound or a precise critical truncated-moment asymptotic.

## 6. Matching power bounds in all the localized lattice regimes

We include the short application of the earlier lower and upper methods, to make the higher-dimensional small-\(a\) scope exact. The two-sided \(d=2,a>0\) consequence is already established in [1].

For the upper bound, in a fixed finite mixing environment Kac's formula and Markov's inequality give
\[
 \Pr_o^\pi(T_o^+\ge n)
 \le\min\left(1,n^{-1}\sum_xR_x\right)
 \le\sum_x\min(1,R_x/n),\quad R_x=\pi(x)/\pi(o).
\]
For sites of ambient distance at most \(D(1+\log n)\), use \(\min(1,t)\le\sqrt t\) and (5) to make each averaged summand at most \(1/\sqrt n\). There are at most \(C_d(1+D(1+\log n))^d\) such sites on any torus. For the rest use \(\min(1,t)\le t^s\) with (4); their summed averaged bound is at most \(C n^{-s}e^{-c D(1+\log n)}\), absorbing the polynomial shell count into a smaller exponential. Choose \(D\) sufficiently large. This proves the upper bound in (1); pass to the lattice by choosing \(N>n\). This direct adaptive-volume split is credited to [5], a sharpening of the small-weight upper of [2].

For the lower bound we use precisely the first-crossing method of [1, §9], which applies with the same inputs in any fixed \(d\). Take a ray length \(M=\lceil D\log n\rceil\) with \(D\) sufficiently large; by (4), \(Q_o(R_M>1/(2n))=o(1)\). Put \(b_n=(1+\log n)^{-B}\) with fixed \(Bh>1\), and by (6) and a union bound the probability that any of the \(2M\) directed transition probabilities of the ray is below \(b_n\) is \(o(1)\). On the resulting high-probability event, let \(j\) be the first index with \(R_j\le1/(2n)\); indeed \(R_0=1\), and by detailed balance across its last edge
\[
 b_n/(2n)\le R_j\le1/(2n).
\]
Pigeonhole over at most \(M\) indices to obtain a fixed index \(j\) with probability at least \(1/(2M)\) of the following environment event: all earlier \(R_i>1/(2n)\), the endpoint ratio in the displayed interval, and reverse path transition probabilities at least \(b_n\). On this event every path-edge conductance is at least \(R_j b_n\) in the normalization \(\pi(o)=1\), so (8) gives \(H_j\ge b_n/j\). Root change (15) then gives
\[
 S_N(n)\ge
 \frac12 \left(\frac{b_n}{2n}\right)^{1/2}
             \frac{b_n}{j}\frac1{2M}
 \ge \frac{b_n^{3/2}}{4\sqrt{2n}M^2}.
\]
Thus \(S_N(n)\ge c n^{-1/2}(1+\log n)^{-2-3B/2}\), uniformly for tori large enough. Pass to the lattice with \(N>n+M\). This proves the stated lower bound and hence the matching logarithmic power limit.

Finally the standard tail sum (or tail integral) criterion for positive moments together with (1) proves finiteness for \(p<1/2\) and divergence for \(p>1/2\). The new endpoint argument (17) proves divergence also at equality, giving exactly (3). The proof is not an all-initial-weight localization theorem in dimension at least three; its sole localization hypothesis is (4), and the known parameter regimes were stated in §1.

## 7. References and priority

[1] B. Stone, *Planar edge-reinforced walk at every finite initial weight: exponential localization and positive recurrent mixing chains*, January 1, 2027. Exact reviewed manuscript SHA-256 a99c13bb24ce0405f0788c5c3ad6c97d108fd81b69d767d55f41b9b3184ecc0d. Theorem 2, Theorem 3, Eq. (35), §9. The all-weight planar localization and matching return-tail power are fully credited; the logarithmic first-crossing argument alone leaves the endpoint moment open.

[2] R. Basu, A. Dhar, G. Kozma and P. Velusamy, *On the First Return Time of the Linearly Edge Reinforced Random Walk*, arXiv:2612.47168v1, December 29, 2026, https://arxiv.org/pdf/2612.47168v1 . Theorem 1 gives the exact-order one-dimensional tail; Theorem 2 and Lemmas 16–18 the high-dimensional small-weight upper and root change Eq. (30); Remark 2 states the all-weight planar localization question. The exact root tilt is classical Merkl–Rolles, as they directly credit.

[3] C. Sabot and P. Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, J. Eur. Math. Soc. 17 (2015), 2353–2378, https://arxiv.org/abs/1111.3991 . Independent Gamma mixture and pinned field representation.

[4] O. Angel, N. Crawford and G. Kozma, *Localization for linearly edge reinforced random walks*, Duke Math. J. 163 (2014), 889–921, https://arxiv.org/pdf/1203.4010 . Theorem 2, uniform small-initial-weight bounded-degree localization.

[5] B. Stone, *Volume-adaptive first-return bounds for edge-reinforced random walks*, December 30, 2026, https://github.com/blakestone-x/math/tree/0bdb4c43a50a8b7e8fdc19a174669861fb36b126/Probability/Kelvin-BasuDharKozmaVelusamy-LERRW-Adaptive-Volume-Return-Bounds-20261230 . Earlier small-weight adaptive split; the accompanying spectral local-law techniques do not supply the present critical lower moment.

Targeted historical and current searches for planar or high-dimensional LERRW half moment, critical return exponent, and matching first-return lower bounds found the original [2] exact-order one-dimensional results and high-dimensional upper, and the credited localization antecedents, but no prior critical half-moment divergence in the localized lattices of dimension at least two. The new endpoint proof is (9)–(17); it is formulated using only finite torus measures, and it assumes no unproved renewal approximation or independent conductance law. It neither asserts a first proof of the lower planar power (already [1]) nor an exact-order tail in higher dimensions.
