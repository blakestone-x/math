# Self-switching ER: exact root-deletion identity, subcritical return limit and critical-window susceptibility law

Candidate companion; no new named conjecture count or external priority claim. Parent program corrects the literal arithmetic in Iacobelli–Ost–Takahashi arXiv:2310.12355v2 Theorem2 and extends to cut-convergent heterogeneous graphs. Source Eq8 gives conditional Kac return, and Theorem2 only reports o(n) when λ≤1. Here derive sharp expectation orders and all-critical-window self-switching occupation distribution. Primary Janson–Łuczak *Susceptibility in subcritical random graphs*, arXiv:0806.0252, Theorems1.1,3.3–3.4, and Janson–Spencer *A point process describing the component sizes in the critical window of the random graph evolution*, arXiv:math/0505529, Thm4.1, Lemma5.1, are essential prior for the susceptibility itself; Aldous 1997 critical component limit already classical. No novelty for those laws. Direct recent return/susceptibility searches located the original IOT and finite-network return-distribution work (including PhysRevE111.064306), not these exact critical-window means and occupation weights; priority provisional.

## Results

For G(n,p_n), fixed root 1 (equivalent by exchangeability to a uniform root), τ the first return, with convention τ=1 when isolated as in source:
1. For np_n→λ∈[0,1),
\[
 E\tau \to e^{-\lambda}+\frac{2(1-e^{-\lambda})}{1-\lambda}.
\tag{1}
\]
2. If np_n=1−ε_n, ε_n↓0, nε_n³→∞,
\[
 E\tau\sim 2(1-e^{-1})/\epsilon_n.
\tag{2}
\]
3. Critical window \(p_n=n^{-1}+t_n n^{-4/3}\), t_n→t∈R:
\[
 n^{-1/3}E\tau\to 2(1-e^{-1})\,\mathcal S(t),
\quad
 \mathcal S(t)=E\sum_i \xi_i(t)^2
             =\int_0^\infty x^2\Lambda_t(x)dx.
\tag{3}
\]
Here \(\xi_i(t)\) are the lengths of the excursions of the reflected standard Brownian motion with drift parameter t and quadratic drift −s²/2, ranked as in Aldous. The explicit intensity, credited to Janson–Spencer Thm4.1 Eq4.7, is
\[
 \Lambda_t(x)=(2\pi)^{-1/2}x^{-5/2}\Psi(x^{3/2})
 \exp\{-x^3/6+tx^2/2-t^2x/2\},
\]
where Ψ(v)=E exp(vL), L area of normalized Brownian excursion. These are annealed mean asymptotics, not a statement about normalized actual τ distribution or concentration of its conditional mean.
4. For self-switching excursions with each cycle sampling t from a fixed probability prior ν of compact support in R, then graph with p_n(t)=n^-1+t n^-4/3, the time-first limiting occupation measure converges in total variation to
\[
 \nu_\infty(dt)=\mathcal S(t)\nu(dt)/\int\mathcal S(v)\nu(dv).
\tag{4}
\]
Thus even an entirely critical-window prior has a nontrivial exact asymptotic occupation law, whereas source's fixed-λ n normalization gives zero at λ=1. Strict subcritical compact priors analogously tilt by (1). No barely-supercritical triangular regime, no simultaneous time-n limit.

## 1. Exact finite-n deletion formula

Let N=n−1≥2 and H=G(N,p_n) obtained by deleting root and all its edges. Independent root degree D~Bin(N,p_n); conditional D=d its neighbors form uniform d-subset of the N vertices, independent of H. Write components of H of vertex counts m_j and edge counts e_j. On D=0 Kac gives τ=1. On D>0 the component of the root has all D incident edges and all edges in each H component hit by a root neighbor, so exact quenched conditional mean
\[
 R=2+\frac2D\sum_j e_j\,1\{\text{component }j\text{ hit}\}.
\tag{5}
\]
For a uniform d-subset, use the ordered d draws without replacement. Probability hit a specified component of size m is at most dm/N and at least dm/N−choose(d,2)m(m−1)/(N(N−1)), by union bound and two-term Bonferroni over draws. Consequently for d≥1
\[
 0\le m/N - P(\text{hit}\mid d,H)/d
 \le (d-1)m^2/[2N(N-1)].
\tag{6}
\]
This is uniform even for multiple large components; no assumption of distinct component hits or independent draws.

Let M_N denote size of uniform vertex's component in H, \(\chi_N=E M_N\), \(Q_N=E M_N^2\); write \(P_0=(1-p_n)^N\). Taking expectation in (5) and (6), we obtain
\[
 E\tau=2-P_0+\frac{2(1-P_0)}N E\sum_j e_jm_j-\mathcal E_N,
\quad
0\le\mathcal E_N\le \frac{ED}{N(N-1)} E\sum_j e_j m_j^2.
\tag{7}
\]

Two elementary exact edge identities bypass surplus-count estimates. Sum over unordered candidate edges uv of H. On presence of uv, its connected component equals the union C(u)∪C(v); this union is identical with or without the edge itself. Hence its size and powers are independent of the presence of that specific edge when computed via this union. Under the unconditional H law,
\[
 E|C(u)\cup C(v)|=2\chi_N-E[M_N1_{\{v\in C(u)\}}]
 =2\chi_N-(Q_N-\chi_N)/(N-1)
\]
by exchangeability of v among N−1 others. Therefore
\[
 \frac1N E\sum_j e_jm_j=(N-1)p_n\chi_N-\frac{p_n}2(Q_N-\chi_N).
\tag{8}
\]
Likewise \(|C(u)\cup C(v)|^2\le2|C(u)|^2+2|C(v)|^2\), so
\[
 E\sum_j e_jm_j^2\le2N(N-1)p_n Q_N.
\tag{9}
\]
Inserting into (7), the useful quantitative identity is
\[
 E\tau=2-P_0+2(1-P_0)(N-1)p_n\chi_N+O[(p_n+Np_n^2)Q_N],
\tag{10}
\]
where the error is nonpositive before O notation, and the bound absolute with universal factor (since Q_N≥χ_N). This holds for any p_n∈[0,1] and arbitrary n≥3. For bounded np, error O(Q_N/n). The root-selection and edge identities are exact, not replacing edge mass by vertex mass via an unproved tree approximation.

## 2. Subcritical and barely subcritical

Janson–Łuczak arXiv:0806.0252 Thm1.1 and Thm3.3–3.4 give \(\chi_N\sim(1-Np_n)^{-1}\), \(Q_N=O((1-Np_n)^{-3})\) whenever N(1−Np_n)^3→∞. Their process-time parametrization t=−log(1−p_n) changes Np to Nt only by O(1/N) for bounded Np, negligible here. This includes fixed λ∈[0,1); alternatively use elementary subcritical GW total progeny moments and local tree convergence. With np_n→λ<1, P0→e^-λ and error vanishes, yielding \(2-e^{-\lambda}+2(1-e^{-\lambda})\lambda/(1-\lambda)\), equal to (1). For ε_n↓0 with nε_n³→∞, \(1-Np_n=\epsilon_n+O(1/n)\), χ_N∼ε_n^-1, Q_N=O(ε_n^-3), and error O(1/(nε_n³))=o(1), so (2) follows.

## 3. Critical window moment inputs and uniform integrability

For fixed t, Janson–Spencer arXiv:math/0505529 Thm4.1 gives intensity Λ_t of the critical limit point process; Lemma5.1 gives all positive moments uniformly bounded for the number of components of size≥δN^{2/3} and their total mass divided by N^{2/3}, for each fixed δ>0. This supplies expectation convergence of the sum of squared scaled components away from zero, including tail at infinity: if total mass of components≥δ scaled by N^{2/3} is Z_N, sum of squared scaled masses is ≤Z_N², and restricting a component to be larger than R makes Z_N≥R, hence uniformly small contribution in expectation by bounded third or fourth moment. To see finite positive limiting coefficient on compact intervals, apply continuous mapping to the point process with endpoints where intensity has no atoms (all fixed positive finite endpoints), then bounded moments imply UI. Integrate its stated intensity. Near zero Λ_t~(2π)^-1/2 x^-5/2, so x²Λ_t integrable; at infinity Ψ(x^{3/2})~(1/2)x³ exp(x³/24) (source Eq3.4), giving exponential cubic decay of integrand. Positivity immediate.

For a self-contained small-size uniform bound, breadth-first component exploration is dominated by total progeny T of a Galton–Watson process with Bin(N,p) offspring, by adding independent Bernoullis up to N each step. Suppose p=N^-1+uN^-4/3, with u in a fixed compact interval. Offspring mean 1+O(N^-1/3). Its survival probability is O(N^-1/3): the equation for survival z is z=1−(1−pz)^N, whose right side has derivative at0 Np and second derivative ≤−c<0 uniformly for z∈[0,1] for large N. Thus either z=0 or z≤C(Np−1)_+. For finite total progeny, Dwass formula gives P(T=k)=k^-1 P(Bin(kN,p)=k−1). The maximal binomial atom bound C/(1+√(kNp(1−p))) gives ≤Ck^-3/2 uniformly. Therefore
\[
 P(M_N\ge k)\le P(T\ge k)\le C(k^{-1/2}+N^{-1/3}).
\tag{11}
\]
(The infinity atom of T is included.) Let L=δN^{2/3}. Summing the tail to L shows
\[
 E[M_N1_{\{M_N\le L\}}]\le C(\sqrt\delta+\delta)N^{1/3}.
\]
Indeed bound by E[min(M_N,L)] and integer rounding harmless. Since χ_N=N^-1 E∑m_j², this precisely bounds small scaled component contribution to χ_N/N^{1/3}. Similarly E[M_N²1_{\{M_N≤N^{2/3}\}}]≤C N by summing 2k P(M_N≥k) to N^{2/3}. The large component part is \(N^{-1}E\sum_{m_j>N^{2/3}}m_j^3\le N E Z_N^3=O(N)\) by Lemma5.1 with δ=1. Thus
\[
 N^{-1/3}\chi_N\to \mathcal S(t),\qquad Q_N=O(N).
\tag{12}
\]
For varying bounded u_N→t, both moments of uniform vertex size are increasing in p by edge coupling. Compare to fixed t±η and use (12) there. Continuity of \(\mathcal S(t)\) follows from its integral formula above, dominated on compact t sets by the integrable near-zero and cubic large-x envelope; squeeze η↓0 gives first convergence, and fixed upper endpoint gives second bound uniformly on compact u. For actual H with N=n−1 and p_n=n^-1+t_n n^-4/3, its critical parameter (Np_n−1)N^{1/3} differs from t_n by o(1). This verifies (12) for H, including the claimed compact uniform bounds.

Now in (10), P0→e^-1, (N−1)p_n→1, error O(Q_N/n)=O(1), while χ_N∼N^{1/3}\mathcal S(t). Divide by n^{1/3} and use N/n→1 to obtain (3). All critical parameters, no restriction to exact p=1/n.

## 4. Occupation law

For each fixed n self-switching excursions are independent identically distributed, conditional on freshly sampled parameter t. Their finite mean is bounded by n²+1, and renewal reward law as in IOT gives time occupation of parameters proportional to E_tτ. Then (3) pointwise in t, with uniform bound E_tτ/n^{1/3}≤C on compact t support by (10)–(12), gives L¹ convergence of the normalized weights by dominated convergence; the denominator limit is strictly positive since \(\mathcal S(t)>0\). Hence TV convergence to (4); factor 2(1−e^-1) cancels. Likewise compact λ subcritical priors in [0,1) follow from uniform moment bounds on compact subsets via (10) and (1). Source's time-first convention retained.

No additional claim for the actual τ/n^{2/3} rare-event distribution or fixed exceptional roots, no general critical-window universality for heterogeneous kernels. No public edits, pending direct independent audit.
